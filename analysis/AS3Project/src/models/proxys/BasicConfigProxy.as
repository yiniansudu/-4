package models.proxys
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import flash.utils.ByteArray;
   import models.GameData;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class BasicConfigProxy extends Proxy
   {
      
      protected var _priority:int = 0;
      
      protected var _dataItem:AssetItem;
      
      protected var _dataIsObject:Boolean;
      
      private var _isXmlObj:Boolean;
      
      public function BasicConfigProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public static function isXmlObj(param1:ByteArray, param2:String) : Boolean
      {
         var _loc3_:int = 0;
         if(false && (GameData.uid == 100 || GameData.uid == 2002))
         {
            _loc3_ = param1.readShort();
            if(!(_loc3_ == 1 || _loc3_ == 0))
            {
               param1.position -= 2;
            }
            if(_loc3_ == 1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function get dataIsObject() : Boolean
      {
         return _dataIsObject;
      }
      
      override public function onRegister() : void
      {
         var _loc1_:AssetManager = AssetManager.getIns();
         _dataItem = _loc1_.getAssetByName("config");
         if(_dataItem && _dataItem.fzDict["version"] == 2)
         {
            _dataIsObject = true;
         }
         load(null);
      }
      
      protected function load(param1:String) : void
      {
         var _loc2_:AssetManager = AssetManager.getIns();
         _loc2_.loadAsset(param1,"bytes",onDataLoadComplete,null,_priority);
      }
      
      protected function onDataLoadComplete(... rest) : void
      {
         var _loc3_:ByteArray = rest[0].data;
         var _loc2_:XML = new XML(_loc3_.toString());
         parseAll(_loc2_);
         _loc2_ = null;
         AssetItem(rest[0]).destory();
      }
      
      protected function parseAll(param1:XML) : void
      {
      }
      
      protected function parse(param1:XML) : void
      {
      }
      
      protected function parseJson(param1:Object) : void
      {
         this.data = param1;
      }
   }
}

