package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.activity.ActivityMediator;
   import modules.activity.ActivityModule;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateActivityCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateActivityCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_ACTIVITY";
         if(Unify.hasCdTime("CreateActivityCmd",2,""))
         {
            return;
         }
         addLoad();
         param = param1.getBody();
         try
         {
            param = JSON.parse(String(param));
         }
         catch(e:*)
         {
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("activity"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:ActivityModule = new ActivityModule();
         var _loc3_:ActivityMediator = new ActivityMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         _loc3_.open(param);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

