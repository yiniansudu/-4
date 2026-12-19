package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.bless.BlessMediator;
   import modules.bless.BlessModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateBlessCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateBlessCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("bless"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:BlessModule = new BlessModule(param);
         var _loc3_:BlessMediator = new BlessMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

