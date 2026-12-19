package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.timeBoat.TimeBoatMediator;
   import modules.timeBoat.TimeBoatModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTimeBoatCmd extends UICommnd
   {
      
      public function CreateTimeBoatCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("timeBoat"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:TimeBoatModule = new TimeBoatModule();
         var _loc3_:TimeBoatMediator = new TimeBoatMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

