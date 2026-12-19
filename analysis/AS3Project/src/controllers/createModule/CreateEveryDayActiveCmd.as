package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.everyDayActive.EveryDayActiveMediator;
   import modules.everyDayActive.EveryDayActiveModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateEveryDayActiveCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateEveryDayActiveCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("everyDayActive"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:EveryDayActiveModule = new EveryDayActiveModule();
         var _loc3_:EveryDayActiveMediator = new EveryDayActiveMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

