package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.sailing.SailingMediator;
   import modules.sailing.SailingModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSailingCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateSailingCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("sailing"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:SailingModule = new SailingModule();
         var _loc3_:SailingMediator = new SailingMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

