"""Build a lightweight diagnostic for repeated transitions. No workload changes."""

import argparse

if __package__:
    from .diagnose import TRACE, build, splice
else:
    from diagnose import TRACE, build, splice


def inventory(src):
    body = splice(
        TRACE,
        "   import flash.utils.getTimer;",
        """   import flash.utils.getTimer;
   import com.game.engine.core.GameFrame;
   import com.game.net.AssetManager;
   import com.greensock.TweenMax;
   import models.managers.ManResourceManager;
   import org.puremvc.as3.core.View;""",
    )
    body = splice(
        body,
        "      public static var cursor:int;",
        """      public static var cursor:int;
      public static function snapshot():void {
         var begin:int=getTimer();
         var counts:Object={};
         AssetManager.getIns().countResources(counts);
         ManResourceManager.getIns().countResources(counts);
         View(View.getInstance()).countResources(counts);
         if(GameFrame.juggler) GameFrame.juggler.countResources(counts);
         counts.tweens=TweenMax.getAllTweens().length;
         save("inventory",begin,counts);
      }""",
    )
    (src / "devlocal/BenchTrace.as").write_bytes(body.encode())

    def edit(relative, changes):
        path = src / (relative + ".as")
        s = path.read_text(encoding="utf-8")
        for before, after in changes:
            s = splice(s, before, after)
        if "BenchTrace." in s:
            s = s.replace("{\n", "{\n   import devlocal.BenchTrace;\n", 1)
            if "import flash.utils.getTimer;" not in s:
                s = s.replace("{\n", "{\n   import flash.utils.getTimer;\n", 1)
        path.write_bytes(s.encode())

    def before(needle, line):
        return (needle, line + "\n         " + needle)

    edit(
        "com/game/net/QueueServiceBase",
        [
            before("this._queueList.push(param1);", 'BenchTrace.save("add",getTimer(),param1.url);'),
            before(
                "this._list[_loc1_.url] = _loc1_;", 'BenchTrace.save("ready",getTimer(),_loc1_.url);'
            ),
        ],
    )
    edit(
        "com/game/net/AssetLoader",
        [
            before(
                "_urlLoader.load(OnlyLocal.request(param1.url));",
                'BenchTrace.save("request",getTimer(),param1.url);',
            ),
            before(
                "_urlLoader.load(OnlyLocal.request(param2));",
                'BenchTrace.save("retry",getTimer(),param1.url);',
            ),
            before(
                "var _loc3_:int = int(_urlLoader.bytesLoaded);",
                'BenchTrace.save("file",getTimer(),_queueList[0].url,_urlLoader.bytesLoaded);',
            ),
            before(
                "loader.loadBytes(param1,lContext);",
                'BenchTrace.save("decode",getTimer(),textureItem.url,param1.length);',
            ),
            before(
                "var item:AssetItem = textureItem;",
                'BenchTrace.save("decoded",getTimer(),textureItem.url);',
            ),
            before(
                "var _loc3_:String = AssetItem(this._queueList[0]).type;",
                'BenchTrace.save("hit",getTimer(),param1.url);',
            ),
            (
                "      public function getCache(param1:String)",
                """      public function countResources(d:Object):void
      {
         d.queued+=_queueList.length;
         if(loader) d.pending++;
         for each(var item:AssetItem in _list)
         {
            if(!item) continue;
            d.entries++;
            if(item.isRemove) d.removed++;
            if(item.loaderInfo) d.swfs++;
            if(item.bitmap) d.bitmaps++;
            d.atlases+=item.atlasCount();
         }
      }

      public function getCache(param1:String)""",
            ),
        ],
    )
    edit(
        "com/game/net/AssetItem",
        [
            before("_textureAltasVec.push(_loc1_);", 'BenchTrace.save("atlas",getTimer(),url);'),
            (
                "      override public function destory() : void\n      {",
                """      public function atlasCount():int { return _textureAltasVec.length; }

      override public function destory() : void
      {
         BenchTrace.save("release",getTimer(),url);""",
            ),
        ],
    )
    edit(
        "com/game/net/AssetManager",
        [
            (
                "      public static function getIns()",
                """      public function countResources(d:Object):void
      {
         d.queued=d.entries=d.removed=d.pending=d.swfs=d.bitmaps=d.atlases=0;
         for each(var l:AssetLoader in _assetLoaders) l.countResources(d);
         _assetPreLoader.countResources(d);
         d.readyQueue=_readyLoadAssets.length;
         d.battleAssets=_battles.length;
         d.toDestroy=_needDestroyURLs.length;
      }

      public static function getIns()""",
            ),
        ],
    )
    edit(
        "com/game/engine/animation/Juggler",
        [
            (
                "      public function destroy() : void",
                """      public function countResources(d:Object):void
      {
         d.animated=d.delayed=0;
         for each(var obj:IAnimatable in _animatables)
         {
            if(obj) d.animated++;
            if(obj is DelayedCall) d.delayed++;
         }
      }

      public function destroy() : void""",
            )
        ],
    )
    edit(
        "models/managers/ManResourceManager",
        [
            (
                "      public static function getIns()",
                """      public function countResources(d:Object):void
      {
         d.men=d.roles=d.clips=d.classes=0;
         var obj:Object;
         for each(obj in _resource) if(obj) d.men++;
         for each(obj in _resourceRole) if(obj) d.roles++;
         for each(obj in _resourceMC) if(obj) d.clips++;
         for each(obj in _resourceClass) if(obj) d.classes++;
      }

      public static function getIns()""",
            )
        ],
    )
    edit(
        "org/puremvc/as3/core/View",
        [
            (
                "      public static function getInstance()",
                """      public function countResources(d:Object):void
      {
         d.mediators=d.subscriptions=0;
         for each(var group:Array in observerMap) if(group) d.subscriptions+=group.length;
         for each(var mediator:Object in mediatorMap) if(mediator) d.mediators++;
      }

      public static function getInstance()""",
            )
        ],
    )


def owners(src):
    """Additional weak-key censuses. Never keep game objects in the trace data."""
    inventory(src)
    probe = src / "devlocal/BenchTrace.as"
    source = probe.read_text(encoding="utf-8")
    source = splice(
        source,
        "   import flash.utils.getTimer;",
        """   import flash.utils.getTimer;
   import flash.utils.Dictionary;
   import flash.system.System;
   import com.game.engine.animation.Juggler;
   import models.managers.BuffModelManager;""",
    )
    source = splice(
        source,
        "      public static function snapshot():void",
        """      private static const names:Dictionary = new Dictionary(true);
      private static const created:Object = {};
      public static function remember(instance:Object,name:String):void {
         names[instance]=name;
         created[name]=int(created[name])+1;
      }
      private static function collectCounts(d:Object):void {
         d.live={};
         d.born={};
         d.slots=d.delayed=0;
         var name:String;
         for(name in created) {
            d.born[name]=created[name];
            d.live[name]=0;
         }
         for(var obj:Object in names) {
            name=names[obj];
            d.live[name]++;
            if(obj is Juggler) {
               var group:Object={};
               Juggler(obj).countResources(group);
               d.slots+=group.animated;
               d.delayed+=group.delayed;
            }
         }
         BuffModelManager.getIns().countBuffs(d);
         d.free=System.freeMemory;
         d.total=System.totalMemoryNumber;
      }
      public static function snapshot():void""",
    )
    source = splice(
        source,
        '         save("inventory",begin,counts);',
        '         collectCounts(counts);\n         save("inventory",begin,counts);',
    )
    probe.write_bytes(source.encode())

    for target in (
        "com/game/engine/animation/Juggler",
        "viewers/container/BattleMapBase",
        "viewers/entitys/man/PlayerEntity",
        "modules/backPack/BackPackModule",
        "com/game/net/AssetLoader",
    ):
        name = target.split("/")[-1]
        path = src / (target + ".as")
        body = path.read_text(encoding="utf-8")
        if "import devlocal.BenchTrace;" not in body:
            body = body.replace("{\n", "{\n   import devlocal.BenchTrace;\n", 1)
        start = "      public function " + name + "()\n      {\n         super();"
        body = splice(body, start, start + f'\n         BenchTrace.remember(this,"{name}");')
        path.write_bytes(body.encode())

    target = src / "models/managers/BuffModelManager.as"
    body = target.read_text(encoding="utf-8")
    needle = "      public static function getIns()"
    body = splice(
        body,
        needle,
        """      public function countBuffs(d:Object):void
      {
         d.buffBuckets=d.buffItems=0;
         for each(var bucket:Array in _instBuffs) {
            d.buffBuckets++;
            if(bucket) d.buffItems+=bucket.length;
         }
      }

"""
        + needle,
    )
    target.write_bytes(body.encode())


def buffers(src):
    """Track the local copy only. Do not keep a reference to the loader, input or copy."""
    owners(src)
    path = src / "com/game/engine/utils/StillFrames.as"
    body = path.read_text(encoding="utf-8")
    body = splice(
        body,
        "   import flash.utils.ByteArray;",
        """   import flash.system.System;
   import flash.utils.getTimer;
   import devlocal.BenchTrace;
   import flash.utils.ByteArray;""",
    )
    start = "            var source:ByteArray = item.loaderInfo.bytes;"
    body = splice(
        body,
        start,
        """            var begin:int = getTimer();
            var m0:Number = System.totalMemoryNumber, f0:Number = System.freeMemory;
"""
        + start
        + """
            var m1:Number = System.totalMemoryNumber, f1:Number = System.freeMemory;
            var pos:uint = source ? source.position : 0;""",
    )
    copy = "            data.writeBytes(source);"
    body = splice(
        body,
        copy,
        copy
        + """
            var m2:Number = System.totalMemoryNumber, f2:Number = System.freeMemory;
            var copyLength:uint = data.length;
            BenchTrace.remember(data,"keyCopy");""",
    )
    end = "                  kept.writeBytes(data,start);"
    body = splice(
        body,
        end,
        end
        + """
                  var m3:Number = System.totalMemoryNumber, f3:Number = System.freeMemory;""",
    )
    body = splice(
        body,
        "                  return MD5.hashBinary(kept) == key;",
        """                  var m4:Number = System.totalMemoryNumber, f4:Number = System.freeMemory;
                  var ok:Boolean = MD5.hashBinary(kept) == key;
                  var m5:Number = System.totalMemoryNumber, f5:Number = System.freeMemory;
                  BenchTrace.save("keyMemory",begin,[item.url,source.length,copyLength,data.length,
                      kept.length,pos,source.position,m0,f0,m1,f1,m2,f2,m3,f3,m4,f4,m5,f5],int(ok));
                  return ok;""",
    )
    path.write_bytes(body.encode())


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group()
    mode.add_argument("--buffers", action="store_true", help="加入版本检查临时副本和分段内存计数")
    mode.add_argument("--owners", action="store_true", help="按类别记录弱键存量和累计构造数")
    args = parser.parse_args()
    build(buffers if args.buffers else owners if args.owners else inventory)
