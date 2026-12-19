package modules.utils
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import models.managers.ResourceManager;
   import models.vo.ResourceVO;
   import modules.basic.BasicSprite;
   import modules.utils.prop.PropList;
   
   public class IconLoad extends BasicSprite
   {
      
      public static const PET_HEAD:String = "petHeadIcon";
      
      public static const INTEGRAL:String = "integralActivity";
      
      protected var icon:Bitmap;
      
      protected var url:String;
      
      protected var callBackComplete:Function;
      
      public var type:String = "";
      
      public function IconLoad()
      {
         super();
      }
      
      public function load(param1:String, param2:int = 0, param3:int = 0, param4:String = null, param5:Function = null) : void
      {
         url = param1;
         callBackComplete = param5;
         removeIcon();
         if(PropList.dataIcon[type + url] == null)
         {
            icon = MaterialManager.getIns().getBitmap("load_prop_icon");
            icon.x = param2;
            icon.y = param3;
            this.addChild(icon);
            if(param4 == null)
            {
               AssetManager.getIns().loadAsset(AssetsURL.getIconUrl(url,type),"pic",onComplete);
            }
            else
            {
               AssetManager.getIns().loadAsset(param4,"pic",onComplete);
            }
         }
         else
         {
            addIcon();
         }
      }
      
      public function getIconUrl(param1:String) : String
      {
         var _loc2_:String = AssetsURL.PATH;
         this.type = type;
         return _loc2_ + "assets/icon/" + param1;
      }
      
      public function getIconUrlByType(param1:String, param2:String) : String
      {
         var _loc3_:String = AssetsURL.PATH;
         this.type = param1;
         return param2;
      }
      
      public function loadByResource(param1:int, param2:String) : void
      {
         var _loc3_:ResourceVO = ResourceManager.getIns().getResourcesByID(param1);
         if(_loc3_)
         {
            load(getIconUrl(_loc3_[param2]));
         }
         else
         {
            CreateComponent.createAutoWarnBar("资源表缺少id:" + param1);
         }
      }
      
      protected function onComplete(... rest) : void
      {
         var _loc2_:AssetItem = rest[0];
         _loc2_.bitmap.smoothing = true;
         PropList.dataIcon[type + url] = _loc2_.bitmap;
         addIcon();
      }
      
      public function removeIcon() : void
      {
         if(icon)
         {
            if(this.contains(icon))
            {
               this.removeChild(icon);
            }
            icon = null;
         }
      }
      
      protected function addIcon() : void
      {
         removeIcon();
         icon = PropList.getCloneIcon(type + url);
         icon.x = icon.y = 0;
         this.addChildAt(icon,0);
         if(Boolean(callBackComplete))
         {
            callBackComplete();
         }
      }
      
      public function addCartoon(param1:String) : void
      {
         param1 = AssetsURL.getCartoonUrl(param1);
         AssetManager.getIns().loadAsset(param1,"swf",onLoadComplete);
      }
      
      private function onLoadComplete(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:MovieClip = _loc3_.loaderInfo.loader.content as MovieClip;
         this.addChild(_loc2_);
      }
      
      override public function dispose() : void
      {
         removeIcon();
         url = null;
         super.dispose();
      }
   }
}

