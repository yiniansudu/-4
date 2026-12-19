package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.themeFight.ThemeFightMediator;
   import modules.themeFight.ThemeFightModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateThemeFightCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateThemeFightCmd()
      {
         "CMD_CREATE_THEME";
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("themeFight"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ThemeFightModule = new ThemeFightModule();
         var _loc3_:ThemeFightMediator = new ThemeFightMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

