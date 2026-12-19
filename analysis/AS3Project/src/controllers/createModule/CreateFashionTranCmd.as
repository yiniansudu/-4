package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.fashionTran.FashionTranMediator;
   import modules.fashionTran.FashionTranModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateFashionTranCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateFashionTranCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("fashionTran"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:FashionTranModule = new FashionTranModule();
         var _loc3_:FashionTranMediator = new FashionTranMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

