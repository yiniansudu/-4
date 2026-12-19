package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.warehouse.WarehouseMediator;
   import modules.warehouse.WarehouseModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateWarehouseCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateWarehouseCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("warehouse"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:WarehouseModule = new WarehouseModule();
         var _loc3_:WarehouseMediator = new WarehouseMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

