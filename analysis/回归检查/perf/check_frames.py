"""Render a second independent original for each hinted frame in an ignored build."""

import argparse
import re
from collections import Counter

if __package__:
    from .check_timelines import EFFECTS, PROJECT, ROLE, approved_tables, inspect
    from .diagnose import TRACE, build, splice
    from .summary import ROOT, read, trace_events
else:
    from check_timelines import EFFECTS, PROJECT, ROLE, approved_tables, inspect
    from diagnose import TRACE, build, splice
    from summary import ROOT, read, trace_events


def pixels(src, *, mark_roles=True):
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
         var references:Array = []; var requested:Boolean=Boolean(repeats);""",
    )
    s = splice(
        s,
        "               // 时间轴和矩形照常推进",
        """               if(requested)
               {
                  var ref:BitmapData = new BitmapData(_loc22_.width,_loc22_.height,true,0);
                  ref.draw(_loc24_,_loc10_);
                  references.push(ref);
               }
               // 时间轴和矩形照常推进""",
    )
    s = splice(
        s,
        "                  repeats = null;",
        """                  BenchTrace.save("guardStop",getTimer(),getQualifiedClassName(param1),_loc13_);
                  repeats = null;""",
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
        """         if(requested)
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
    if mark_roles:
        path = src / "com/game/engine/utils/StillFrames.as"
        body = path.read_text(encoding="utf-8")
        body = splice(
            body,
            "   import com.game.net.AssetItem;",
            "   import com.game.net.AssetItem;\n   import devlocal.BenchTrace;\n   import flash.utils.getTimer;",
        )
        for _, field, *_ in EFFECTS.values():
            if field == "DEFAULT_EFFECT":
                statement = "return DEFAULT_EFFECT;"
            else:
                (statement,) = re.findall(r"return matches[^;\n]+ \? " + field + r" : null;", body)
            body = splice(
                body,
                statement,
                'BenchTrace.save("guardTry",getTimer(),getQualifiedClassName(clip),clip.numChildren);\n         '
                + statement,
            )
        path.write_bytes(body.encode())


def fallback(src):
    # Deliberately invalidate only the expected metadata key in a diagnostic source copy.
    # The original assets, playback, drawing and game logic stay intact.
    pixels(src, mark_roles=False)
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


def stale(src):
    """Invalidate just the local reference snapshot on frame 3. Never mutate a real child."""
    pixels(src)
    path = src / "com/game/engine/utils/StillFrames.as"
    body = path.read_text(encoding="utf-8")
    body = splice(
        body,
        "         var index:int = 0;",
        """         if(frame == 3 && parts.length) parts[0] = null;
         var index:int = 0;""",
    )
    path.write_bytes(body.encode())


def expected_assets(mode):
    keys = {"3001/1", "3002/1", "3506/1V490", ROLE}
    if mode == "battle":
        keys.update(("3004/1", "3006/1V1", "1001500/1"))
    return Counter("assets/man/" + k + ".swf" for k in keys)


def role_effects(worn):
    # On a fresh process with real equipment, the 517 role rendering is intentionally unoptimized.
    return {name: row for name, row in EFFECTS.items() if not worn or name == "effect5_1"}


def verify(mode, events, wrong_key, quick, lost_reference=False, *, worn=False):
    effects = role_effects(worn)
    if worn and (wrong_key or lost_reference):
        raise ValueError("穿装备重启只用于正常原图检查")
    if mode not in ("battle", "dense"):
        raise ValueError("此处只核对朱雀街或未央宫的目标场景")
    base = {"battle": (36, 1458, 853), "dense": (17, 712, 328)}[mode]
    tags = Counter(e[0] for e in events)
    errors = [e[3:] for e in events if e[0] == "mismatch"]
    if errors:
        raise ValueError(("像素、引用或快速排除结果错误", errors[:5]))
    frames = sum(e[4] for e in events if e[0] == "clip")
    assets = Counter(e[3] for e in events if e[0] == "keyProbe")
    stops = [tuple(e[3:]) for e in events if e[0] == "guardStop"]
    attempted = Counter(tuple(e[3:]) for e in events if e[0] == "guardTry")
    if wrong_key:
        if attempted or assets != expected_assets(mode) or lost_reference or stops:
            raise ValueError(("回退检查未覆盖所有已知资源", assets))
        expected = (0, 0, 0)
    else:
        if attempted != Counter((name, 15 * effect[2]) for name, effect in effects.items()):
            raise ValueError("子树检查入口或部件数不符")
        if assets or Counter(stops) != Counter((name, 3) for name in effects if lost_reference):
            raise ValueError(("版本或引用回退状态不符", assets, stops))
        if verified_clips(events) != expected_clips(mode, lost_reference, worn=worn):
            raise ValueError("片段名称、长度或静帧所在位置不符")
        expected = (
            base[0] + len(effects),
            base[1] + sum(x[3] for x in effects.values()),
            base[2] + (len(effects) if lost_reference else sum(x[4] for x in effects.values())),
        )
    observed = (tags["clip"], frames, tags["held"])
    # These two fixtures fully convert the same set of assets once per process.
    expected_rejections = {"battle": 562, "dense": 419}[mode]
    if observed != expected or (quick and tags["rejected"] != expected_rejections):
        raise ValueError(("动画、帧数、静帧或快速排除覆盖不完整", observed, expected, tags))
    return dict(tags), frames


def expected_clips(mode, lost_reference, *, worn=False):
    # Match names, lengths and every held index. Some common names occur in several assets.
    predicted = Counter()
    assets = expected_assets(mode)
    for path, _, _, table in approved_tables(
        (PROJECT / "analysis/AS3Project/src/com/game/engine/utils/StillFrames.as").read_text(
            encoding="utf-8"
        )
    ):
        if f"assets/man/{path}.swf" in assets:
            for name, mask in re.findall(r'"([^"]+)":"([01]+)"', table):
                predicted[
                    (name, len(mask), tuple(i for i, flag in enumerate(mask) if flag == "1"))
                ] += 1
    masks = inspect((PROJECT / "造梦西游4/assets/man" / (ROLE + ".swf")).read_bytes())[2]
    for name, (_, _, _, n, _) in role_effects(worn).items():
        positions = (
            (1,) if lost_reference else tuple(i for i, flag in enumerate(masks[name]) if flag == "1")
        )
        predicted[(name, n, positions)] += 1
    return predicted


def verified_clips(events):
    actual = Counter()
    pending = []
    for tag, _, _, name, value in events:
        if tag == "held":
            pending.append((name, value))
        elif tag == "clip":
            if any(part != name for part, _ in pending):
                raise ValueError("标记在错误的片段内")
            actual[(name, value, tuple(i for _, i in pending))] += 1
            pending = []
    if pending:
        raise ValueError("静帧缺少片段结束记录")
    return actual


def same_build(report, expected):
    digest = report["sha256"]
    if (
        not re.fullmatch("[0-9a-f]{64}", digest)
        or report["game"] != "game-" + digest[:16] + ".swf"
        or expected is not None
        and digest != expected
    ):
        raise ValueError("检查文件名与构建哈希，不能混合不同构建")
    return digest


def check(prefix, wrong_key, quick, lost_reference=False, *, expected=None):
    if not re.fullmatch("[0-9a-f]{4,32}", prefix):
        raise ValueError("请输入报告的唯一十六进制前缀")
    (path,) = (ROOT / "reports").glob("ZaomengRegression-" + prefix + "*.json")
    report = read(path)
    if not (
        report.get("ok")
        and report.get("exit") == report.get("workerExit") == 0
        and report["保护检查"]["对比路径数"] > 0
        and report["保护检查"]["变化路径"] == []
        and report["runs"]
    ):
        raise ValueError("报告未通过或保护发生变化")
    digest = same_build(report, expected)
    kit = report["mode"] == "kitFire"
    kinds = [r["kind"] for r in report["runs"]]
    if (kit and kinds != ["kitFire", "fireShots"]) or (not kit and set(kinds) != {report["mode"]}):
        raise ValueError("报告中的场景不符")
    for run in report["runs"]:
        if not re.fullmatch("run-[0-9a-f]{12}", run["session"]) or run["exit"] != 0:
            raise ValueError("无效会话")
        folder = ROOT / "造梦西游4/sessions" / run["session"]
        if read(folder / "process.json")["exit"] != 0:
            raise ValueError("进程退出异常")
        events = trace_events(folder)
        mode = "dense" if kit else run["kind"]
        worn = kit and run["kind"] == "fireShots"
        result = verify(mode, events, wrong_key, quick, lost_reference, worn=worn)
        print(prefix, run["session"], result)
    return digest


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    fault = parser.add_mutually_exclusive_group()
    fault.add_argument("--stale", action="store_true", help="第 3 帧令临时对照引用失配")
    fault.add_argument("--fallback", action="store_true", help="故意使结构键不匹配并核实原始路径")
    parser.add_argument("--quick", action="store_true", help="要求实际核对了快速排除")
    parser.add_argument("--check", nargs="+", metavar="PREFIX", help="检查已有报告，不构建")
    args = parser.parse_args()
    if args.check:
        digest = None
        for key in args.check:
            digest = check(key, args.fallback, args.quick, args.stale, expected=digest)
    elif args.quick:
        parser.error("--quick 只用于 --check")
    else:
        build(fallback if args.fallback else stale if args.stale else pixels)
