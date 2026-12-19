package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.title.TitleMediator;
   import modules.title.TitleModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTitleCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreateTitleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         if(param1.getBody())
         {
            param = param1.getBody();
         }
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("title"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:TitleModule = new TitleModule();
         var _loc3_:TitleMediator = new TitleMediator(null,_loc2_);
         _loc3_.param = param;
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

