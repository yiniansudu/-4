package models.managers
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.vo.AssetVO;
   import com.game.utils.Singleton;
   import flash.display.DisplayObject;
   import flash.utils.Dictionary;
   import models.proxys.ResourceProxy;
   import models.vo.ResourceVO;
   
   public class ResourceManager extends Singleton
   {
      
      private static var _CONFIG:String = "";
      
      private var _assets:AssetManager = AssetManager.getIns();
      
      private var _dicts:Dictionary;
      
      private var _assetvo:Vector.<AssetVO>;
      
      private var _starlingFactory:Dictionary = new Dictionary();
      
      private var _manTextures:Dictionary = new Dictionary();
      
      private var _manTexturesAssetItems:Array = [];
      
      private var _resources:Dictionary = new Dictionary();
      
      private var _assetsDict:Dictionary = new Dictionary();
      
      public function ResourceManager()
      {
         super();
         _dicts = new Dictionary();
         _assetvo = new Vector.<AssetVO>();
      }
      
      public static function get CONFIG() : String
      {
         return _CONFIG;
      }
      
      public static function set CONFIG(param1:String) : void
      {
         _CONFIG = param1;
      }
      
      public static function getIns() : ResourceManager
      {
         return Singleton.getIns(ResourceManager);
      }
      
      public function get assetsDict() : Dictionary
      {
         return _assetsDict;
      }
      
      public function addAssetVo(param1:AssetVO, param2:Boolean, param3:String) : void
      {
         _assetsDict[param1.data.name] = param1;
      }
      
      public function removeAssetVos() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AssetVO = null;
         _loc2_ = 0;
         while(_loc2_ < _assetvo.length)
         {
            _loc1_ = _assetvo[_loc2_];
            _loc1_ = null;
            _loc2_++;
         }
         _assetvo.splice(0,_assetvo.length);
      }
      
      public function getAssetURLByName(param1:String) : String
      {
         var _loc4_:String = null;
         var _loc3_:AssetItem = null;
         var _loc2_:AssetVO = getAssetVO(param1);
         if(_loc2_)
         {
            _loc4_ = _loc2_.url;
         }
         else
         {
            _loc3_ = getAsset(param1,null);
            if(_loc3_)
            {
               return _loc3_.url;
            }
         }
         return _loc4_;
      }
      
      public function getAsset(param1:String, param2:String) : AssetItem
      {
         var _loc3_:AssetItem = _assets.getAsset(param1);
         return null;
      }
      
      public function getAssetVO(param1:String) : AssetVO
      {
         return _assetsDict[param1];
      }
      
      public function getUIByName(param1:String) : DisplayObject
      {
         return null;
      }
      
      public function addResources(param1:String, param2:ResourceVO) : void
      {
         _resources[param1] = param2;
      }
      
      public function setResources(param1:Dictionary) : void
      {
         _resources = param1;
      }
      
      public function getResourcesByID(param1:int) : ResourceVO
      {
         var _loc2_:ResourceVO = null;
         if(!_resources)
         {
            return null;
         }
         if(!_resources[param1])
         {
            _loc2_ = ResourceProxy.getResVoById(param1);
            if(_loc2_)
            {
               _resources[param1] = _loc2_;
               return _loc2_;
            }
         }
         return _resources[param1];
      }
   }
}

