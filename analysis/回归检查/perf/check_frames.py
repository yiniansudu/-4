"""Render a second independent original for each hinted frame in an ignored build."""

import argparse
import re
from collections import Counter

if __package__:
    from .diagnose import TRACE, build, splice
    from .summary import ROOT, read, trace_events
else:
    from diagnose import TRACE, build, splice
    from summary import ROOT, read, trace_events


def pixels(src):
    (src / "devlocal/BenchTrace.as").write_bytes(TRACE.encode())
    path = src / "com/game/engine/utils/BitmapUtils.as"
    s = path.read_text(encoding="utf-8")
    s = splice(
        s,
        "   import flash.display.Bitmap;",
        """   import devlocal.BenchTrace;
   import flash.utils.getTimer;
   import flash.display.Bitmap;""",
    )
    s = splice(
        s,
        "         var _loc25_:Array = [];",
        """         var _loc25_:Array = [];
         var references:Array = [];""",
    )
    s = splice(
        s,
        "               // 时间轴和矩形照常推进",
        """               if(repeats)
               {
                  var ref:BitmapData = new BitmapData(_loc22_.width,_loc22_.height,true,0);
                  ref.draw(_loc24_,_loc10_);
                  references.push(ref);
               }
               // 时间轴和矩形照常推进""",
    )
    mark = (
        "                  _loc23_.push(HELD_FRAME);"
        if "HELD_FRAME" in s
        else "                  _loc14_ = _loc14_.clone();"
    )
    s = splice(
        s,
        mark,
        '                  BenchTrace.save("held",getTimer(),getQualifiedClassName(param1),_loc19_);\n'
        + mark,
    )
    s = splice(
        s,
        "         return [_loc23_,_loc25_];",
        """         if(repeats)
         {
            BenchTrace.save("clip",getTimer(),getQualifiedClassName(param1),references.length);
            if(_loc23_.length!=_loc12_ || _loc25_.length!=_loc12_ || references.length!=_loc12_)
               BenchTrace.save("mismatch",getTimer(),"length");
            for(var i:int=0;i<references.length;i++)
            {
               if(!(_loc23_[i] is BitmapData) || references[i].compare(_loc23_[i])!==0)
                  BenchTrace.save("mismatch",getTimer(),"pixels-"+getQualifiedClassName(param1),i);
               if(i>0)
               {
                  var delta:Object = references[i-1].compare(references[i]);
                  if((delta===0)!=(_loc23_[i-1]===_loc23_[i]))
                     BenchTrace.save("mismatch",getTimer(),"identity-"+getQualifiedClassName(param1),i);
                  if(delta is BitmapData) BitmapData(delta).dispose();
                  references[i-1].dispose();
               }
            }
            if(references.length) references.pop().dispose();
         }
         return [_loc23_,_loc25_];""",
    )
    # If the optional inequality filter is present, prove every rejection by running the original.
    if "var midX:int = _loc4_.width >> 1;" in s:
        anchor = """                  _loc6_++;
                  continue;
               }
               _loc5_ = _loc4_.compare(_loc2_);"""
        s = splice(
            s,
            anchor,
            """                  var diff:Object=_loc4_.compare(_loc2_);
                  BenchTrace.save("rejected",getTimer());
                  if(diff===0) BenchTrace.save("mismatch",getTimer(),"rejected equal",_loc6_);
                  if(diff is BitmapData) BitmapData(diff).dispose();
"""
            + anchor,
        )
    path.write_bytes(s.encode())


def fallback(src):
    # Deliberately invalidate only the expected metadata key in a diagnostic source copy.
    # The original assets, playback, drawing and game logic stay intact.
    pixels(src)
    path = src / "com/game/engine/utils/StillFrames.as"
    body = path.read_text(encoding="utf-8")
    body = splice(
        body,
        "   import com.game.net.AssetItem;",
        """   import com.game.net.AssetItem;
   import flash.utils.getTimer;
   import devlocal.BenchTrace;""",
    )
    body = splice(
        body,
        "return MD5.hashBinary(kept) == key;",
        """
                  var current:String = MD5.hashBinary(kept);
                  if(current == key)
                     devlocal.BenchTrace.save("keyProbe",flash.utils.getTimer(),item.url);
                  return current == key + "x";""",
    )
    path.write_bytes(body.encode())


def verify(mode, events, wrong_key, quick):
    expected = {"battle": (36, 1458, 853), "dense": (17, 712, 328)}[mode]
    tags = Counter(e[0] for e in events)
    errors = [e[3:] for e in events if e[0] == "mismatch"]
    if errors:
        raise ValueError(("像素、引用或快速排除结果错误", errors[:5]))
    frames = sum(e[4] for e in events if e[0] == "clip")
    assets = {e[3] for e in events if e[0] == "keyProbe"}
    if wrong_key:
        if len(assets) != (6 if mode == "battle" else 3):
            raise ValueError(("回退检查未覆盖所有已知资源", assets))
        expected = (0, 0, 0)
    elif assets:
        raise ValueError("回退构建不能当作逐帧检查")
    observed = (tags["clip"], frames, tags["held"])
    if observed != expected or (quick and not tags["rejected"]):
        raise ValueError(("动画、帧数、静帧或快速排除覆盖不完整", observed, expected, tags))
    return dict(tags), frames


def check(prefix, wrong_key, quick):
    if not re.fullmatch("[0-9a-f]{4,32}", prefix):
        raise ValueError("请输入报告的唯一十六进制前缀")
    (path,) = (ROOT / "reports").glob("ZaomengRegression-" + prefix + "*.json")
    report = read(path)
    if not (
        report.get("ok")
        and report.get("exit", 0) == 0
        and report["保护检查"]["变化路径"] == []
        and report["runs"]
    ):
        raise ValueError("报告未通过或保护发生变化")
    for run in report["runs"]:
        if not re.fullmatch("run-[0-9a-f]{12}", run["session"]) or run["exit"] != 0:
            raise ValueError("无效会话")
        events = trace_events(ROOT / "造梦西游4/sessions" / run["session"])
        print(prefix, run["session"], verify(run["kind"], events, wrong_key, quick))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--fallback", action="store_true", help="故意使结构键不匹配并核实原始路径")
    parser.add_argument("--quick", action="store_true", help="要求实际核对了快速排除")
    parser.add_argument("--check", nargs="+", metavar="PREFIX", help="检查已有报告，不构建")
    args = parser.parse_args()
    if args.check:
        for key in args.check:
            check(key, args.fallback, args.quick)
    elif args.quick:
        parser.error("--quick 只用于 --check")
    else:
        build(fallback if args.fallback else pixels)
