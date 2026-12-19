package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.chatPrivate.ChatPrivateMediator;
   import modules.chatPrivate.ChatPrivateModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateChatPrivateCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateChatPrivateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("chatPrivate"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ChatPrivateModule = new ChatPrivateModule();
         var _loc3_:ChatPrivateMediator = new ChatPrivateMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

