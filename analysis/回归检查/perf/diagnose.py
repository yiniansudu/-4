"""Generate an instrumented build in builds/. Never edits the working source."""

import re
import shutil
import subprocess
import uuid
from pathlib import Path

PROJECT = Path(__file__).resolve().parents[2] / "AS3Project"
TRACE = """package devlocal {
   import flash.utils.getTimer;
   public class BenchTrace {
      public static var data:Array = new Array(120000);
      public static var cursor:int;
      public static var overflow:Boolean;
      public static var pairs:int;
      public static var tests:int;
      public static var hits:int;
      public static function save(tag:String, begin:int, detail:*=null, extra:int=0):void {
         if(cursor+5>data.length){overflow=true; return;}
         data[cursor++]=tag;
         data[cursor++]=begin;
         data[cursor++]=getTimer();
         data[cursor++]=detail;
         data[cursor++]=extra;
      }
   }
}
""".replace("detail:*=null", "detail:* = null")


def splice(text, old, new):
    if text.count(old) != 1:
        raise ValueError((old, text.count(old)))
    return text.replace(old, new)


def instrument(src, extra_probe=None, *, only_extra=False):
    (src / "devlocal/BenchTrace.as").write_bytes(TRACE.encode())

    def write(path, body):
        for symbol in ("devlocal.BenchTrace", "flash.utils.getTimer"):
            if (
                symbol in body
                and "import " + symbol + ";" not in body
                and not (symbol.startswith("flash.") and "import flash.utils.*;" in body)
            ):
                body = body.replace("{", "{\n   import " + symbol + ";", 1)
        path.write_bytes(body.encode())

    def wrap(file, method, key="null", extra="0", tag=None, condition="true", prefix=""):
        path = src / (file + ".as")
        body = path.read_text(encoding="utf-8")
        (head,) = re.finditer(r"^      [^\n]*function " + method + r"\([^\n]*\n      \{", body, re.M)
        tail = body.index("\n      }", head.end())
        start = "\n         var perfStart:int=flash.utils.getTimer();" + prefix + "\n         try {"
        end = (
            "\n         } finally { if("
            + condition
            + ') devlocal.BenchTrace.save("'
            + (tag or method)
            + '",perfStart,'
            + key
            + ","
            + extra
            + "); }"
        )
        if ": void" not in head.group():
            end += " return null;"
        write(path, body[: head.end()] + start + body[head.end() : tail] + end + body[tail:])

    def change(file, old, new):
        path = src / (file + ".as")
        write(path, splice(path.read_text(encoding="utf-8"), old, new))

    if only_extra:
        extra_probe(src, wrap, change)
        return
    wrap("controllers/GoInBattleCmd", "onLoadC")
    wrap("controllers/GoInBattleCmd", "onLoadC1")
    wrap("models/managers/DragonResourceManager", "buildRes", "param1")
    wrap("models/managers/DragonResourceManager", "build13", "param1")
    wrap("dragonBones/objects/DataSerializer", "decompressData")
    wrap("dragonBones/objects/DataParser", "parseData")
    wrap("models/managers/ManResourceManager", "buildResourceByMan", "param1")
    wrap("models/managers/ManResourceManager", "buildResourceByRole", "param1")
    wrap(
        "com/game/engine/utils/BitmapUtils", "drawMcToBitmapdatas", "param1.name", "param1.totalFrames"
    )
    wrap("com/game/engine/utils/BitmapUtils", "clearSameKeyFrame", "param1.length")
    wrap(
        "com/game/net/AssetLoader",
        "onLoaderComplete",
        "perfUrl",
        prefix=" var perfUrl:String=textureItem ? textureItem.url : null;",
    )
    wrap(
        "com/game/net/AssetItem",
        "destory",
        "perfUrl",
        tag="release",
        prefix=" var perfUrl:String=this.url;",
    )
    wrap("modules/backPack/BackPackMediator", "onRegister", tag="bagRegister")
    wrap("modules/backPack/BackPackMediator", "backFunction", tag="bagAction")
    wrap("controllers/RequestServerCmd", "execute", tag="request")
    wrap(
        "models/vo/UserVO",
        "updateHP",
        "this.charID",
        "int(this.hp-perfHp)",
        condition="this.hp != perfHp",
        prefix=" var perfHp:Number=this.hp;",
    )
    wrap("viewers/entitys/man/RoleEntity", "handKey", "param1", "param2")
    wrap("utils/Physics", "step", tag="physics")
    for manager, tag in (
        ("BattleModelManager", "battleModel"),
        ("BuffModelManager", "buff"),
        ("BehaviorManager", "behavior"),
    ):
        wrap("models/managers/" + manager, "advanceTime", tag=tag)
    wrap(
        "viewers/container/BattleMapBase",
        "checkCollide",
        "devlocal.BenchTrace.pairs",
        tag="collision",
        prefix=" devlocal.BenchTrace.pairs=devlocal.BenchTrace.tests=devlocal.BenchTrace.hits=0;",
    )
    change(
        "viewers/container/BattleMapBase",
        'devlocal.BenchTrace.save("collision",',
        'devlocal.BenchTrace.save("checks",perfStart,devlocal.BenchTrace.tests,devlocal.BenchTrace.hits); devlocal.BenchTrace.save("collision",',
    )
    if extra_probe is not None:
        extra_probe(src, wrap, change)
        return
    bitmap = "com/game/engine/utils/BitmapUtils"
    change(
        bitmap,
        "var _loc24_:Sprite = new Sprite();",
        "var boundsStart:int=flash.utils.getTimer(); var _loc24_:Sprite = new Sprite();",
    )
    change(
        bitmap,
        "var _loc11_:Object = {};",
        'devlocal.BenchTrace.save("bounds",boundsStart,param1.name,_loc12_); var _loc11_:Object = {};',
    )
    change(
        bitmap,
        "_loc5_ = _loc4_.compare(_loc2_);",
        """
               var sameSize:Boolean=_loc4_.width==_loc2_.width && _loc4_.height==_loc2_.height;
               var mismatch:Boolean=false;
               var compareStart:int=flash.utils.getTimer();
               if(sameSize) {
                  var mx:int=_loc4_.width>>1;
                  var my:int=_loc4_.height>>1;
                  mismatch=_loc4_.getPixel32(mx,my)!=_loc2_.getPixel32(mx,my) ||
                     _loc4_.getPixel32(mx>>1,my)!=_loc2_.getPixel32(mx>>1,my) ||
                     _loc4_.getPixel32(mx,my>>1)!=_loc2_.getPixel32(mx,my>>1);
               }
               _loc5_ = _loc4_.compare(_loc2_);
               var category:int= !sameSize ? 0 : (_loc5_ is BitmapData ? (mismatch ? 1 : 2) : (mismatch ? 3 : 4));
               devlocal.BenchTrace.save("comparison",compareStart,category,_loc4_.width*_loc4_.height);""",
    )
    for field, line in [
        ("pairs", "_loc5_ = param2[_loc6_];"),
        ("tests", "if(_loc4_.getCollidedWidth(_loc5_))"),
        ("hits", "_loc4_.collided(_loc4_,_loc5_);"),
    ]:
        change("com/game/engine/battle/Collide", line, "devlocal.BenchTrace." + field + "++; " + line)


def build(instrumenter=instrument):
    work = PROJECT / "builds" / ("trace-" + uuid.uuid4().hex[:10])
    work.mkdir(parents=True)
    for item in ("src", "lib"):
        shutil.copytree(PROJECT / item, work / item)
    for item in ("Build-Swf.ps1", "all.xml", "local-services.swc"):
        shutil.copy2(PROJECT / item, work / item)
    instrumenter(work / "src")
    print(work, flush=True)
    subprocess.run(["pwsh", "-NoProfile", "-File", str(work / "Build-Swf.ps1")], check=True)


if __name__ == "__main__":
    build()
