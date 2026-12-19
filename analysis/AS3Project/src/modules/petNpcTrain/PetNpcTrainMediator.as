package modules.petNpcTrain
{
   import models.constants.Const;
   import modules.MediatorBasic;
   import modules.petNpcTrain.controller.GoPetNpcPkCmd;
   import modules.petNpcTrain.view.PetPkLayoutMediator;
   import modules.petNpcTrain.view.PkNpcPetMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetNpcTrainMediator extends MediatorBasic
   {
      
      private var _viewer:PetNpcTrainModule;
      
      public function PetNpcTrainMediator(param1:String = null, param2:Object = null)
      {
         NAME = "PetTrainMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as PetNpcTrainModule;
         super.onRegister();
      }
      
      public function open(param1:Object) : void
      {
         if(param1 == 0)
         {
            facade.sendNotification("OPEN_PET_LAYOUT");
         }
         else
         {
            facade.sendNotification("OPEN_PK_NPC_PET",param1);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerCommand("CMD_GO_PET_NPC_PK",GoPetNpcPkCmd);
         facade.registerMediator(new PkNpcPetMediator("PK_NPC_PET_MEDIATOR",_viewer));
         facade.registerMediator(new PetPkLayoutMediator("PET_LAYOUT_MEDIATOR",_viewer));
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if(Const.CLOSE_MODULE === _loc2_)
         {
            removeMySelf();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [Const.CLOSE_MODULE];
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("PK_NPC_PET_MEDIATOR");
         facade.removeMediator("PET_LAYOUT_MEDIATOR");
         _viewer.destroy();
         super.onRemove();
      }
   }
}

