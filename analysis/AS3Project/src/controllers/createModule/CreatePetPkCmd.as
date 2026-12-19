package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.petPk.PetPkMediator;
   import modules.petPk.PetPkModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreatePetPkCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreatePetPkCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         addLoad();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("petPk"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:PetPkModule = new PetPkModule();
         var _loc3_:PetPkMediator = new PetPkMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

