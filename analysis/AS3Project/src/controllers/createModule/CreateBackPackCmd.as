package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.backPack.BackPackMediator;
   import modules.backPack.BackPackModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateBackPackCmd extends UICommnd
   {
      
      public function CreateBackPackCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("backpack"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         if(ModuleManager.getIns().hasModule("BackPackMediator"))
         {
            return;
         }
         var _loc2_:BackPackModule = new BackPackModule();
         var _loc3_:BackPackMediator = new BackPackMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

