package modules.petEquipDrop
{
   import models.constants.Const;
   import modules.BasicMediator;
   import modules.activity.controller.AgainFightCmd;
   import modules.petEquipDrop.view.PEDLayoutMediator;
   import modules.petEquipDrop.view.PetEquipDrop2Mediator;
   import modules.petEquipDrop.view.PetEquipDrop3Mediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetEquipDropMediator extends BasicMediator
   {
      
      private var devLocal_viewer:PetEquipDropModule;
      
      public function PetEquipDropMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as PetEquipDropModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new PEDLayoutMediator("PED_LAYOUT",devLocal_viewer));
         facade.registerMediator(new PetEquipDrop2Mediator("PED_E_D_2",devLocal_viewer));
         facade.registerMediator(new PetEquipDrop3Mediator("PED_E_D_3",devLocal_viewer));
         facade.registerCommand("AGAIN_FIGHT",AgainFightCmd);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(devLocal_viewer.canFight)
         {
            if(devLocal_viewer.vo.remainNum > 0)
            {
               facade.sendNotification("cmdCreateBattle",devLocal_viewer.vo.dungeonId);
            }
            else
            {
               _loc2_ = devLocal_viewer.vo.dungeonId;
               _loc3_ = devLocal_viewer.vo.ticket;
               facade.sendNotification("AGAIN_FIGHT",{
                  "copyId":_loc2_,
                  "YB":_loc3_
               });
            }
         }
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_bz":
               facade.sendNotification("OPEN_PED_LAYOUT");
               break;
            default:
               devLocal_viewer.updateLevel(Number(param1.split("_")[1]));
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TIME_REPEAT":
               devLocal_viewer.updateBtn();
               break;
            case "UPDATE_PED_PET":
               devLocal_viewer.createPetLayout();
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.paramData == 2)
         {
            facade.sendNotification("OPEN_PED_E_D_2");
         }
         else if(param1.paramData == 3)
         {
            facade.sendNotification("OPEN_PED_E_D_3");
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_PED_PET");
         nameList.push(Const.CLOSE_MODULE);
         nameList.push("UPDATE_TIME_REPEAT");
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("PED_LAYOUT");
         facade.removeMediator("PED_E_D_2");
         facade.removeMediator("PED_E_D_3");
         facade.removeCommand("AGAIN_FIGHT");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

