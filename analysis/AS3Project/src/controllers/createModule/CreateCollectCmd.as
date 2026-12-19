package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.collect.CollectMediator;
   import modules.collect.CollectModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateCollectCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateCollectCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("collect"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:CollectModule = new CollectModule();
         var _loc3_:CollectMediator = new CollectMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

