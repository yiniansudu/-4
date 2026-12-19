package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.refine.RefineMediator;
   import modules.refine.RefineModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateRefineCmd extends UICommnd
   {
      
      protected var data:Object;
      
      public function CreateRefineCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_REFINE";
         data = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("refine"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:RefineModule = new RefineModule(data);
         var _loc3_:RefineMediator = new RefineMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

