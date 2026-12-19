package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.nextCopyNotice.NextCopyNoticeMediator;
   import modules.nextCopyNotice.NextCopyNoticeModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateNextCopyNoticeCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateNextCopyNoticeCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("nextCopyNotice"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:NextCopyNoticeModule = new NextCopyNoticeModule(param);
         var _loc3_:NextCopyNoticeMediator = new NextCopyNoticeMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

