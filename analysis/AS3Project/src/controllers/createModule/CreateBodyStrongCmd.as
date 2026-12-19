package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.bodyStrong.BodyStrongMediator;
   import modules.bodyStrong.BodyStrongModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateBodyStrongCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateBodyStrongCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("bodyStrong"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:BodyStrongModule = new BodyStrongModule();
         var _loc3_:BodyStrongMediator = new BodyStrongMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

