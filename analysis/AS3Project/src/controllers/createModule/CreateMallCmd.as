package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.mall.MallMediator;
   import modules.mall.MallModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateMallCmd extends UICommnd
   {
      
      private var mallType:int;
      
      public function CreateMallCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         if(param1.getBody() == null)
         {
            mallType = 0;
         }
         else
         {
            mallType = int(param1.getBody());
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("mall"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:MallModule = new MallModule();
         var _loc3_:MallMediator = new MallMediator(null,_loc2_);
         _loc3_.mallType = mallType;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

