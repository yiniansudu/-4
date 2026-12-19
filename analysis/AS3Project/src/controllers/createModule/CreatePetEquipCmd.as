package controllers.createModule
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CreatePetEquipCmd extends SimpleCommand
   {
      
      public function CreatePetEquipCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CREATE_PET_EQUIP";
         facade.sendNotification("CMD_CREATE_ACTIVITY",{"activityId":52});
      }
   }
}

