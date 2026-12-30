"""生成一次性诊断源码，编译产物只供私桌定位，禁止用作发布或版本对照。"""
import argparse
import re
import shutil
import uuid
from pathlib import Path

TRACE = """package devlocal {
   import flash.utils.getTimer;
   public final class BenchTrace {
      public static var data:Array=[];
      public static var cursor:int;
      public static function save(tag:String,t:int,id:* = null,n:int=0):void {
         if(cursor>=300000) throw new Error("trace overflow");
         data.push(tag,t,getTimer(),id,n);
         cursor+=5;
      }
   }
}
"""


def instrument(src, file, method, key="null", extra="0", condition="true", prefix=""):
    path = src/(file+".as")
    body = path.read_text(encoding="utf8")
    for imp in ("devlocal.BenchTrace","flash.utils.getTimer"):
        if "import "+imp+";" not in body and not (imp.startswith("flash.") and "import flash.utils.*;" in body):
            body=body.replace("{","{\n   import "+imp+";",1)
    head, = re.finditer(r"^      [^\n]*function "+method+r"\([^\n]*\n      \{",body,re.M)
    end = body.index("\n      }",head.end())
    startCode = "\n         var benchStart:int=flash.utils.getTimer();"+prefix+"\n         try {"
    finishCode = ('\n         } finally { if('+condition+') devlocal.BenchTrace.save("'+method+'",benchStart,'+key+','+extra+'); }')
    if ": void" not in head.group():
        finishCode += " return null;"
    path.write_bytes((body[:head.end()]+startCode+body[head.end():end]+finishCode+body[end:]).encode())


def stage(project):
    original=project/"analysis/AS3Project"
    folder=original/"builds"/("wing-trace-"+uuid.uuid4().hex[:10])
    folder.mkdir(parents=True)
    for name in ("src","lib"):
        shutil.copytree(original/name,folder/name)
    for name in ("all.xml","Build-Swf.ps1","local-services.swc"):
        shutil.copy2(original/name,folder/name)
    src=folder/"src"
    (src/"devlocal/BenchTrace.as").write_bytes(TRACE.encode())
    for method in ("onLoadC","onLoadC1"):
        instrument(src,"controllers/GoInBattleCmd",method)
    instrument(src,"models/managers/ManResourceManager","buildResourceByMan","param1")
    instrument(src,"models/managers/DragonResourceManager","buildRes","param1")
    instrument(src,"com/game/engine/utils/BitmapUtils","drawMcToBitmapdatas","param1.name","param1.totalFrames")
    instrument(src,"com/game/engine/utils/BitmapUtils","clearSameKeyFrame","param1.length")
    instrument(src,"com/game/net/AssetLoader","onLoaderComplete","benchUrl",
               prefix=" var benchUrl:String=textureItem ? textureItem.url : null;")
    instrument(src,"viewers/entitys/weapons/TakeZhouYin","releaseSkill","param1")
    instrument(src,"viewers/entitys/weapons/TakeZhouYin","advanceTime","this.skillId",condition="flash.utils.getTimer()-benchStart>=3")
    instrument(src,"viewers/entitys/man/PlayerEntity","releaseSkc","param1 ? param1.id : 0")
    instrument(src,"viewers/entitys/man/PlayerEntity","addSKillEntity","param1","param2 ? param2.id : 0")
    instrument(src,"models/managers/DragonResourceManager","getArmature","param1",condition="flash.utils.getTimer()-benchStart>=2")
    instrument(src,"com/game/engine/core/GameFrame","onEnterFrame")
    return folder


if __name__=="__main__":
    parser=argparse.ArgumentParser()
    parser.add_argument("--project",type=Path,default=Path(__file__).resolve().parents[3])
    print(stage(parser.parse_args().project))
