package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.tenWater.TenWaterMediator;
   import modules.tenWater.TenWaterModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTenWaterCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateTenWaterCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("tenWater"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:TenWaterModule = new TenWaterModule();
         var _loc3_:TenWaterMediator = new TenWaterMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

