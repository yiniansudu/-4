package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.newYearSign.NewYearSignMediator;
   import modules.newYearSign.NewYearSignModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateNewYearSignCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateNewYearSignCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("newYearSign"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:NewYearSignModule = new NewYearSignModule();
         var _loc3_:NewYearSignMediator = new NewYearSignMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

