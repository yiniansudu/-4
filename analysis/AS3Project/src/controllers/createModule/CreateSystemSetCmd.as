package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.systemset.SystemSetMediator;
   import modules.systemset.SystemSetModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSystemSetCmd extends UICommnd
   {
      
      public function CreateSystemSetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("systemset"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:SystemSetModule = new SystemSetModule();
         var _loc3_:SystemSetMediator = new SystemSetMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

