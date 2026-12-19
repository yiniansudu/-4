package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.createRole.CreateRoleMediator;
   import modules.createRole.CreateRoleModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateNewPlayCmd extends UICommnd
   {
      
      private var data:Object;
      
      public function CreateNewPlayCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         super.execute(param1);
         data = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("createRole"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:CreateRoleModule = new CreateRoleModule(data);
         var _loc3_:CreateRoleMediator = new CreateRoleMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

