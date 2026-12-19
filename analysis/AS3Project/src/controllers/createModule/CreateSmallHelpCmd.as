package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.smallHelp.SmallHelpMediator;
   import modules.smallHelp.SmallHelpModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSmallHelpCmd extends UICommnd
   {
      
      public static var OnReadying:Boolean = false;
      
      private var param:Object;
      
      public function CreateSmallHelpCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         OnReadying = true;
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("smallHelp"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         OnReadying = false;
         this.removeChild(load);
         load = null;
         var _loc2_:SmallHelpModule = new SmallHelpModule();
         var _loc3_:SmallHelpMediator = new SmallHelpMediator(null,_loc2_);
         _loc2_.setData(String(param));
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

