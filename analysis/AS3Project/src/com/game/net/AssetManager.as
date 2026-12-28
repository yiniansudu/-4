package com.game.net
{
   import com.game.engine.utils.StringUtil;
   import com.game.net.interfaceClass.IQueueVO;
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.ResourceManager;
   
   public class AssetManager extends Singleton
   {
      
      private var _assetLoaders:Vector.<AssetLoader>;
      
      private var _readyLoadAssets:Vector.<IQueueVO>;
      
      private var _needDestroyURLs:Array = [];
      
      private var _oldNeedDestroyURLs:Dictionary = new Dictionary();
      
      private var _nowStartLoadURLs:Vector.<String> = new Vector.<String>();
      
      private var _assetPreLoader:AssetLoader;
      
      private var _battles:Vector.<AssetItem> = new Vector.<AssetItem>();
      
      private var _battleUrls:Vector.<String> = new Vector.<String>();
      
      public function AssetManager()
      {
         var _loc1_:AssetLoader = null;
         var _loc2_:int = 0;
         super();
         _assetLoaders = new Vector.<AssetLoader>();
         _assetPreLoader = new AssetLoader();
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = new AssetLoader();
            _loc1_.name = "loader" + _loc2_;
            _assetLoaders.push(_loc1_);
            _loc2_++;
         }
         _readyLoadAssets = new Vector.<IQueueVO>();
      }
      
      public static function getIns() : AssetManager
      {
         return Singleton.getIns(AssetManager);
      }
      
      public function get nowStartLoadURLs() : Vector.<String>
      {
         return _nowStartLoadURLs;
      }
      
      public function loadAsset(param1:String, param2:String = "swf", param3:Function = null, param4:Function = null, param5:int = 0, param6:int = 0, param7:Object = null, param8:Function = null) : void
      {
         var _loc8_:AssetLoader = null;
         var _loc9_:AssetItem = new AssetItem();
         _loc9_.id = AssetLoader.ID++;
         _loc9_.type = param2;
         _loc9_.url = param1;
         _loc9_.priority = param5;
         _loc9_.param = param7;
         _loc9_.onCompleteFunc = param3;
         _loc9_.onProgressFunc = param4;
         _loc9_.onErrorFunc = param8;
         if(param6 == 1)
         {
            _loc8_ = _assetLoaders[0];
         }
         else
         {
            _loc8_ = getLoader();
         }
         _loc8_.add(_loc9_);
      }
      
      private function getLoader() : AssetLoader
      {
         var _loc1_:AssetLoader = null;
         var _loc2_:* = null;
         var _loc4_:int = 0;
         var _loc3_:int = int(_assetLoaders[0].length);
         _loc4_ = 0;
         while(_loc4_ < _assetLoaders.length)
         {
            _loc1_ = _assetLoaders[_loc4_];
            if(_loc1_.length <= _loc3_)
            {
               _loc2_ = _loc1_;
               _loc3_ = int(_loc1_.length);
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      public function pushAsset(param1:String, param2:String = "texture", param3:Function = null, param4:Function = null, param5:int = 0, param6:int = 0, param7:Object = null) : void
      {
         var _loc9_:int = AssetsURL.PATH.length;
         var _loc11_:String = param1.slice(_loc9_);
         _loc11_ = StringUtil.trim(_loc11_);
         if(_loc11_.length < 1)
         {
            throw new Error("路径空的");
         }
         var _loc10_:AssetItem = new AssetItem();
         _loc10_.id = AssetLoader.ID++;
         _loc10_.type = param2;
         _loc10_.url = param1;
         _loc10_.priority = param5;
         _loc10_.param = param7;
         _loc10_.onCompleteFunc = param3;
         _loc10_.onProgressFunc = param4;
         var _loc8_:AssetLoader = getLoader();
         _loc8_.push(_loc10_);
      }
      
      public function addAssets(param1:String, param2:String = "texture", param3:Function = null, param4:Function = null, param5:int = 0, param6:int = 0, param7:Function = null) : void
      {
         var _loc7_:AssetItem = new AssetItem();
         _loc7_.id = AssetLoader.ID++;
         _loc7_.type = param2;
         _loc7_.url = param1;
         _loc7_.channel = param6;
         _nowStartLoadURLs.push(param1);
         _loc7_.onCompleteFunc = param3;
         _loc7_.onProgressFunc = param4;
         _loc7_.onErrorFunc = param7;
         _readyLoadAssets.push(_loc7_);
      }
      
      public function startLoadReadyAssets() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:AssetLoader = null;
         // 缓存命中可同步进入下一个批次，先移交本批，避免重入重复投递。
         var batch:Vector.<IQueueVO> = _readyLoadAssets;
         _readyLoadAssets = new Vector.<IQueueVO>();
         _loc3_ = 0;
         while(_loc3_ < batch.length)
         {
            _loc2_ = batch[_loc3_].channel;
            if(_loc2_ == 1)
            {
               _loc1_ = _assetLoaders[0];
            }
            else
            {
               _loc1_ = getLoader();
            }
            _loc1_.add(batch[_loc3_]);
            _loc3_++;
         }
      }
      
      public function getAssetByName(param1:String) : AssetItem
      {
         var _loc3_:* = ResourceManager.getIns().getAssetURLByName(param1);
         if(_loc3_ == null)
         {
            _loc3_ = param1;
         }
         return getCache(_loc3_);
      }
      
      public function getAsset(param1:String) : AssetItem
      {
         return getCache(param1);
      }
      
      public function getClass(param1:String, param2:String) : Class
      {
         var _loc3_:Class = null;
         var _loc4_:AssetItem = getAssetByName(param1);
         if(_loc4_ && _loc4_.loaderInfo)
         {
            if(!_loc4_.loaderInfo.applicationDomain.hasDefinition(param2))
            {
               return null;
            }
            _loc3_ = _loc4_.loaderInfo.applicationDomain.getDefinition(param2) as Class;
         }
         return _loc3_;
      }
      
      public function pushNeedDestroyURL(param1:String) : void
      {
         _needDestroyURLs.push(param1);
      }
      
      public function removeNeedDestroy() : void
      {
         var _loc1_:AssetItem = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _needDestroyURLs.length)
         {
            _loc1_ = getCache(_needDestroyURLs[_loc3_]);
            if(_loc1_)
            {
               _loc1_.destory();
            }
            _loc1_ = null;
            _loc3_++;
         }
         _loc2_;
         _loc2_ = 0;
         while(_loc2_ < _assetLoaders.length)
         {
            _assetLoaders[_loc2_].removeDestroyed();
            _loc2_++;
         }
         _needDestroyURLs.splice(0,_needDestroyURLs.length);
      }
      
      private function getCache(param1:String) : AssetItem
      {
         var _loc2_:AssetItem = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _assetLoaders.length)
         {
            _loc2_ = _assetLoaders[_loc3_].getCache(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function resetNeedDestroy(param1:int, param2:int) : void
      {
         _oldNeedDestroyURLs[param2] = _needDestroyURLs.splice(0,_needDestroyURLs.length);
         if(param1 != -1)
         {
            _needDestroyURLs = _oldNeedDestroyURLs[param1];
         }
      }
      
      public function unload(param1:Boolean = false) : void
      {
         var _loc2_:int = 0;
         _nowStartLoadURLs.splice(0,_nowStartLoadURLs.length);
         if(param1)
         {
            _loc2_ = 0;
            while(_loc2_ < _assetLoaders.length)
            {
               _assetLoaders[_loc2_].unload();
               _loc2_++;
            }
         }
      }
      
      public function unloadByUrl(param1:String) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _assetLoaders.length)
         {
            _assetLoaders[_loc2_].unloadByUrl(param1);
            _loc2_++;
         }
      }
      
      public function addPreAss(param1:String, param2:int = 0) : void
      {
         var _loc3_:int = AssetsURL.PATH.length;
         var _loc5_:String = param1.slice(_loc3_);
         _loc5_ = StringUtil.trim(_loc5_);
         if(_loc5_.length < 1)
         {
            throw new Error("路径空的");
         }
         var _loc4_:AssetItem = new AssetItem();
         _loc4_.id = AssetLoader.ID++;
         _loc4_.type = null;
         _loc4_.url = param1;
         _loc4_.priority = param2;
         _assetPreLoader.add(_loc4_);
      }
      
      public function addBattleByUrl(param1:String) : void
      {
         _battleUrls.push(param1);
      }
      
      public function addBattle(param1:AssetItem) : void
      {
         _battles.push(param1);
      }
      
      public function clearBattle() : void
      {
         var _loc4_:int = 0;
         var _loc2_:AssetItem = null;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         _loc1_ = 0;
         _loc2_ = null;
         _loc4_ = 0;
         while(_loc4_ < _battles.length)
         {
            _loc2_ = _battles[_loc4_];
            if(_loc2_)
            {
               _loc1_ = 0;
               while(_loc1_ < _assetLoaders.length)
               {
                  _assetLoaders[_loc1_].removeCache(_loc2_.url);
                  _loc1_++;
               }
               _loc2_.destory();
            }
            _loc4_++;
         }
         _battles.length = 0;
         _loc3_ = 0;
         while(_loc3_ < this._battleUrls.length)
         {
            _loc1_ = 0;
            while(_loc1_ < _assetLoaders.length)
            {
               _assetLoaders[_loc1_].removeCache(this._battleUrls[_loc3_]);
               _loc1_++;
            }
            _loc2_ = getAsset(this._battleUrls[_loc3_]);
            if(_loc2_)
            {
               _loc2_.destory();
            }
            _loc3_++;
         }
         _battleUrls.length = 0;
      }
   }
}

