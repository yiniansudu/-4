package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.recharge.RechargeMediator;
   import modules.recharge.RechargeModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateRechargeCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateRechargeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("recharge"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:RechargeModule = new RechargeModule();
         var _loc3_:RechargeMediator = new RechargeMediator(null,_loc2_);
         _loc3_.index = int(param);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

