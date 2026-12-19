package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.resurrection.ResurrectionMediator;
   import modules.resurrection.ResurrectionModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateResurrectionCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateResurrectionCmd()
      {
         super();
         "CMD_CREATE_RESURRECTION";
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("resurrection"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ResurrectionModule = new ResurrectionModule();
         var _loc3_:ResurrectionMediator = new ResurrectionMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         _loc3_.open(param);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

