package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.shop.ShopMediator;
   import modules.shop.ShopModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateShopCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var type:int = 0;
      
      public function CreateShopCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         OnReadying = true;
         type = int(param1.getBody());
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("shop"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ShopModule = new ShopModule();
         var _loc3_:ShopMediator = new ShopMediator(null,_loc2_);
         _loc3_.type = type;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         OnReadying = false;
      }
   }
}

