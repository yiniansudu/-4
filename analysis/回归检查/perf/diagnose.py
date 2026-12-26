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


def instrument(src):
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
    wrap("viewers/container/SWBattleMap", "onKeyDown", "param1.keyCode")
    wrap("viewers/container/SWBattleMap", "onKeyUp", "param1.keyCode")
    wrap("viewers/container/SWBattleMap", "onEnter", tag="battle")
    for tag, line in [
        ("physics", "_physic.step();"),
        ("collision", "checkCollide();"),
        ("battleModel", "BattleModelManager.getIns().advanceTime(param1);"),
        ("buff", "BuffModelManager.getIns().advanceTime(param1);"),
        ("behavior", "BehaviorManager.getIns().advanceTime(param1);"),
        ("user", "updateUservo(param1);"),
    ]:
        detail = "null,0"
        before = after = ""
        if tag == "collision":
            before = " devlocal.BenchTrace.pairs=devlocal.BenchTrace.tests=devlocal.BenchTrace.hits=0;"
            after = ' devlocal.BenchTrace.save("checks",pcollision,devlocal.BenchTrace.tests,devlocal.BenchTrace.hits);'
            detail = "devlocal.BenchTrace.pairs,0"
        change(
            "viewers/container/SWBattleMap",
            line,
            before
            + " var p"
            + tag
            + ":int=flash.utils.getTimer(); "
            + line
            + ' devlocal.BenchTrace.save("'
            + tag
            + '",p'
            + tag
            + ","
            + detail
            + ");"
            + after,
        )
    for field, line in [
        ("pairs", "_loc5_ = param2[_loc6_];"),
        ("tests", "if(_loc4_.getCollidedWidth(_loc5_))"),
        ("hits", "_loc4_.collided(_loc4_,_loc5_);"),
    ]:
        change("com/game/engine/battle/Collide", line, "devlocal.BenchTrace." + field + "++; " + line)


def build():
    work = PROJECT / "builds" / ("trace-" + uuid.uuid4().hex[:10])
    work.mkdir(parents=True)
    for item in ("src", "lib"):
        shutil.copytree(PROJECT / item, work / item)
    for item in ("Build-Swf.ps1", "all.xml", "local-services.swc"):
        shutil.copy2(PROJECT / item, work / item)
    instrument(work / "src")
    print(work, flush=True)
    subprocess.run(["pwsh", "-NoProfile", "-File", str(work / "Build-Swf.ps1")], check=True)


if __name__ == "__main__":
    build()
