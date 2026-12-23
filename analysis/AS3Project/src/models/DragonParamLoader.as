package models
{
   import com.game.net.AssetBundleLoader;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import dragonBones.factories.NativeFactory;
   import models.managers.DragonResourceManager;
   
   public class DragonParamLoader
   {
      
      private var callBack:Function;
      
      private var url:String;
      
      private var type:int;
      
      private var _bun:AssetBundleLoader;
      
      private var isDelete:Boolean;

      private static const READY_TIMEOUT_MS:uint = 30000;

      private var waitStarted:int;

      private var waitingFactory:NativeFactory;
      
      private var skeJson:*;
      
      private var tjson:*;
      
      public var id:int;
      
      public function DragonParamLoader(param1:String, param2:Function, param3:int = 1)
      {
         var _loc4_:AssetItem = null;
         var _loc6_:AssetItem = null;
         var _loc5_:AssetItem = null;
         super();
         this.type = param3;
         this.url = param1;
         this.callBack = param2;
         if(param3 == 1)
         {
            AssetManager.getIns().loadAsset(param1,"bytes",onc1,null,0,0,param1);
         }
         else if(param3 == 3)
         {
            _loc4_ = AssetManager.getIns().getAsset(param1 + "_skeleton.json");
            _loc6_ = AssetManager.getIns().getAsset(param1 + "_texture.json");
            _loc5_ = AssetManager.getIns().getAsset(param1 + "_texture.png");
            if(_loc4_ && _loc4_.isReady && _loc6_ && _loc6_.isReady && _loc5_ && _loc5_.isReady)
            {
               onc3(null);
            }
            else
            {
               _bun = new AssetBundleLoader();
               _bun.addEventListener("complete",this.onc3);
               _bun.add(param1 + "_skeleton.json","bytes");
               _bun.add(param1 + "_texture.json","bytes");
               _bun.add(param1 + "_texture.png","pic");
               _bun.start();
            }
         }
         else if(param3 == 13)
         {
            _bun = new AssetBundleLoader();
            _bun.addEventListener("complete",this.onc13);
            _bun.add(param1 + ".swf","bytes");
            _bun.start();
         }
      }
      
      protected function onc13(param1:Event) : void
      {
         var _loc3_:* = undefined;
         var _loc10_:int = 0;
         var _loc9_:String = null;
         if(isDelete)
         {
            return;
         }
         var _loc6_:AssetItem = AssetManager.getIns().getAsset(url + ".swf");
         var _loc2_:ByteArray = _loc6_.data;
         _loc2_.position = 0;
         var _loc4_:Object = _loc2_.readObject();
         var _loc7_:int = int(_loc4_.fn);
         _loc10_ = 0;
         while(_loc10_ < _loc7_)
         {
            _loc4_ = _loc2_.readObject();
            ByteArray(_loc4_).inflate();
            _loc4_ = ByteArray(_loc4_).readObject();
            _loc9_ = "";
            for(var _loc8_:String in _loc4_)
            {
               _loc9_ += _loc8_ + ",";
            }
            if(_loc4_.name.indexOf("skeleton.json") > -1)
            {
               _loc4_.data.uncompress();
               skeJson = _loc4_.data.toString();
            }
            else if(_loc4_.name.indexOf("texture.json") > -1)
            {
               _loc4_.data.uncompress();
               tjson = _loc4_.data.toString();
            }
            else if(_loc4_.name.indexOf("texture.png") > -1)
            {
               _loc4_.data.uncompress();
               _loc3_ = _loc4_.data;
            }
            _loc10_++;
         }
         var _loc5_:Loader = new Loader();
         _loc5_.loadBytes(_loc3_);
         _loc5_.contentLoaderInfo.addEventListener("complete",this.pngload);
      }
      
      protected function pngload(param1:Event) : void
      {
         var _loc3_:Loader = param1.currentTarget.loader;
         var _loc2_:Bitmap = _loc3_.content as Bitmap;
         var _loc4_:BitmapData = _loc2_.bitmapData;
         if(!DragonResourceManager.getIns().getFactory(url))
         {
            DragonResourceManager.getIns().build3(url,skeJson,tjson,_loc4_);
         }
         else
         {
            _loc4_.dispose();
            _loc3_.unload();
         }
         this.callBack.call(null,[this.url]);
      }
      
      protected function onc3(param1:Event) : void
      {
         if(isDelete)
         {
            return;
         }
         if(_bun)
         {
            _bun.removeEventListener("complete",this.onc3);
         }
         var _loc2_:AssetItem = AssetManager.getIns().getAsset(url + "_skeleton.json");
         var _loc4_:AssetItem = AssetManager.getIns().getAsset(url + "_texture.json");
         var _loc3_:AssetItem = AssetManager.getIns().getAsset(url + "_texture.png");
         DragonResourceManager.getIns().build3(url,_loc2_.data.toString(),_loc4_.data.toString(),_loc3_.bitmap.bitmapData.clone());
         AssetManager.getIns().addBattle(_loc2_);
         AssetManager.getIns().addBattle(_loc4_);
         AssetManager.getIns().addBattle(_loc3_);
         this.callBack.call(null,[this.url]);
         this.isDelete = true;
      }
      
      private function onc1(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         var manager:DragonResourceManager = DragonResourceManager.getIns();
         manager.buildRes(_loc2_.url,_loc2_.data);
         waitingFactory = manager.getFactory(_loc2_.url);
         waitStarted = getTimer();
         setTimeout(this.ready,33);
      }
      
      private function ready() : void
      {
         if(isDelete)
         {
            return;
         }
         var manager:DragonResourceManager = DragonResourceManager.getIns();
         var current:Boolean = waitingFactory != null && manager.getFactory(url) === waitingFactory;
         // 正常加载仍按原来的全局就绪条件等待。超时后只允许本次已就绪的工厂回调。
         if(current && !manager.getAllReady() && uint(getTimer() - waitStarted) < READY_TIMEOUT_MS)
         {
            setTimeout(this.ready,33);
            return;
         }
         var done:Function = callBack;
         isDelete = true;
         callBack = null;
         waitingFactory = null;
         if(current && manager.getFactoryReady(url))
         {
            done.call(null,[url]);
         }
      }
   }
}

