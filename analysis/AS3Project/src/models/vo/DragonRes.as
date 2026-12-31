package models.vo
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import dragonBones.objects.DataParser;
   import dragonBones.objects.DragonBonesData;
   import dragonBones.textures.NativeTextureAtlas;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Loader;
   import flash.events.Event;
   import flash.system.ImageDecodingPolicy;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   import models.proxys.DragonFactory;
   
   public class DragonRes
   {
      
      private var skeJson:String;
      
      private var tjson:String;
      
      private var url:String;
      
      private var callBack:Function;
      
      private var _dragonFactory:DragonFactory;
      
      public function DragonRes(param1:DragonFactory, param2:String, param3:Function)
      {
         var _loc5_:* = undefined;
         var _loc10_:int = 0;
         super();
         this._dragonFactory = param1;
         this.callBack = param3;
         this.url = param2;
         var _loc8_:AssetItem = AssetManager.getIns().getAsset(param2 + ".swf");
         var _loc4_:ByteArray = _loc8_.data;
         _loc4_.position = 0;
         var _loc6_:Object = _loc4_.readObject();
         var _loc9_:int = int(_loc6_.fn);
         SimpleTextLog.getIns().log2("len1=" + _loc9_,getTimer());
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc6_ = _loc4_.readObject();
            ByteArray(_loc6_).inflate();
            _loc6_ = ByteArray(_loc6_).readObject();
            if(_loc6_.name.indexOf("skeleton.json") > -1)
            {
               _loc6_.data.uncompress();
               skeJson = _loc6_.data.toString();
            }
            else if(_loc6_.name.indexOf("texture.json") > -1)
            {
               _loc6_.data.uncompress();
               tjson = _loc6_.data.toString();
            }
            else if(_loc6_.name.indexOf("texture.png") > -1)
            {
               _loc6_.data.uncompress();
               _loc5_ = _loc6_.data;
            }
            _loc10_++;
         }
         SimpleTextLog.getIns().log2("len2=",getTimer());
         var _loc7_:Loader = new Loader();
         // 明王咒印间隔约 15 秒重播，让 AIR 在加载时解码这两张大图集。
         if(isSealAtlas)
         {
            var context:LoaderContext = new LoaderContext();
            context.imageDecodingPolicy = ImageDecodingPolicy.ON_LOAD;
            _loc7_.loadBytes(_loc5_,context);
         }
         else
         {
            _loc7_.loadBytes(_loc5_);
         }
         _loc7_.contentLoaderInfo.addEventListener("complete",this.pngload);
      }
      
      private function get isSealAtlas() : Boolean
      {
         return url == "assets/man/9300300/man" || url == "assets/man/9300300/skill";
      }

      protected function pngload(param1:Event) : void
      {
         var _loc4_:Loader = param1.currentTarget.loader;
         var _loc3_:Bitmap = _loc4_.content as Bitmap;
         var _loc7_:BitmapData = _loc3_.bitmapData;
         this._dragonFactory;
         if(_dragonFactory.deleted)
         {
            return;
         }
         if(isSealAtlas)
         {
            // AIR 30 仅指定 ON_LOAD 仍会在重播时停顿。让原图集在交给工厂前完成首次像素访问。
            _loc7_.getPixel32(0,0);
         }
         var _loc6_:Object = JSON.parse(this.skeJson);
         var _loc5_:DragonBonesData = DataParser.parseData(_loc6_);
         var _loc2_:NativeTextureAtlas = new NativeTextureAtlas(_loc7_,JSON.parse(tjson));
         _dragonFactory.fillBitmapSmooth = true;
         _dragonFactory.addSkeletonData(_loc5_);
         _dragonFactory.addTextureAtlas(_loc2_);
         _loc4_.unload();
         SimpleTextLog.getIns().log2("len3=",getTimer());
         this.callBack.call(null,[this.url]);
      }
   }
}

