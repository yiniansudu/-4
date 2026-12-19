package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.hardCopy.HardCopyMediator;
   import modules.hardCopy.HardCopyModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateHardCopyCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateHardCopyCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_HARD_COPY";
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("hardCopy"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc3_:HardCopyModule = new HardCopyModule();
         var _loc4_:HardCopyMediator = new HardCopyMediator(null,_loc3_);
         _loc3_.setData(int(param));
         facade.registerMediator(_loc4_);
         addChild(_loc3_);
         ModuleManager.getIns().add(_loc4_);
         var _loc2_:Object = facade.retrieveMediator("TownMapMediator").getViewComponent();
         _loc2_.mouseChildren = _loc2_.mouseEnabled = true;
      }
   }
}

