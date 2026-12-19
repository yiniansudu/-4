package controllers.createModule
{
   import com.game.net.AssetManager;
   import controllers.UICommnd;
   import models.constants.Const;
   import models.managers.ModuleManager;
   import models.managers.ResourceManager;
   import modules.pet.PetMediator;
   import modules.pet.PetModule;
   import modules.pet.model.PetModelManager;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreatePetCmd extends UICommnd
   {
      
      private var param:Object;
      
      public function CreatePetCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         param = param1.getBody();
         if(PetModelManager.getIns().getPetInfoVos().length > 0)
         {
            addLoad();
            AssetManager.getIns().loadAsset(ResourceManager.getIns().getAssetURLByName("pet"),"swf",onLoadC,onProgree);
         }
         else
         {
            CreateComponent.createAutoWarnBar("",3,60);
            facade.sendNotification(Const.OPEN_CLOSE_MODULE,{"boo":true});
         }
      }
      
      protected function onLoadC(... rest) : void
      {
         this.removeChild(load);
         load = null;
         var _loc2_:PetModule = new PetModule(param);
         var _loc3_:PetMediator = new PetMediator(null,_loc2_);
         facade.registerMediator(_loc3_);
         addChild(_loc2_);
         ModuleManager.getIns().add(_loc3_);
      }
   }
}

