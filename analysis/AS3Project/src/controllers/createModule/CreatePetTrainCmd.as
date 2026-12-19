package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.petNpcTrain.PetNpcTrainMediator;
   import modules.petNpcTrain.PetNpcTrainModule;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreatePetTrainCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreatePetTrainCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         addLoad();
         param = param1.getBody();
         AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("petTrain"),"swf",onLoadC,onProgree);
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:PetNpcTrainModule = new PetNpcTrainModule();
         var _loc3_:PetNpcTrainMediator = new PetNpcTrainMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
         _loc3_.open(param);
      }
   }
}

