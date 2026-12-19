package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.NewGuidManager;
   import models.managers.ResourceManager;
   import modules.loginGift.LoginGiftMediator;
   import modules.loginGift.LoginGiftModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateLoginGiftCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateLoginGiftCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("loginGift"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:LoginGiftModule = new LoginGiftModule();
         var _loc3_:LoginGiftMediator = new LoginGiftMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().next();
         }
      }
   }
}

