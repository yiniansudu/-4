package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.gamehelp.GameHelpMediator;
   import modules.gamehelp.GameHelpModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateGameHelpCmd extends UICommnd
   {
      
      private var data:Object;
      
      public function CreateGameHelpCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         data = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("gameHelp"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:GameHelpModule = new GameHelpModule(data);
         var _loc3_:GameHelpMediator = new GameHelpMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

