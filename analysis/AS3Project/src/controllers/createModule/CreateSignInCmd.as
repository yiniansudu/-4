package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.signIn.SignIn2016Mediator;
   import modules.signIn.SignIn2016Module;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateSignInCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateSignInCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("signIn"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:SignIn2016Module = new SignIn2016Module();
         var _loc3_:SignIn2016Mediator = new SignIn2016Mediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

