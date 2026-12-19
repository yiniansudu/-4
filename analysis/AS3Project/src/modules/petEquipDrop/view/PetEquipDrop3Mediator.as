package modules.petEquipDrop.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetEquipDrop3Mediator extends Mediator
   {
      
      private var viewer:PetEquipDrop3Module;
      
      private var container:Sprite;
      
      public function PetEquipDrop3Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         viewer = new PetEquipDrop3Module();
         viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(viewer.canFight)
         {
            if(viewer.vo.remainNum > 0)
            {
               facade.sendNotification("cmdCreateBattle",viewer.vo.dungeonId);
            }
            else
            {
               _loc2_ = viewer.vo.dungeonId;
               _loc3_ = viewer.vo.ticket;
               facade.sendNotification("AGAIN_FIGHT",{
                  "copyId":_loc2_,
                  "YB":_loc3_
               });
            }
         }
      }
      
      protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               facade.sendNotification(Const.CLOSE_MODULE);
               break;
            case "btn_bz":
               facade.sendNotification("OPEN_PED_LAYOUT");
               break;
            default:
               viewer.updateLevel(Number(param1.split("_")[1]));
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_TIME_REPEAT":
               if(viewer.parent)
               {
                  viewer.updateBtn();
               }
               break;
            case "UPDATE_PED_PET":
               if(viewer.parent)
               {
                  viewer.createPetLayout();
               }
               break;
            case "OPEN_PED_E_D_3":
               container.addChild(viewer);
               addSimpleteButtonEvent();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PED_E_D_3","UPDATE_PED_PET","UPDATE_TIME_REPEAT"];
      }
      
      protected function addSimpleteButtonEvent() : void
      {
         var _loc1_:int = 0;
         this.removeSimpleteButtonEvent();
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].addEventListener("click",onBtnClick);
            _loc1_++;
         }
      }
      
      protected function removeSimpleteButtonEvent() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < viewer.simpleteButtons.length)
         {
            viewer.simpleteButtons[_loc1_].removeEventListener("click",onBtnClick);
            _loc1_++;
         }
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         this.buttonHandler(param1.currentTarget.name);
      }
      
      override public function onRemove() : void
      {
         removeSimpleteButtonEvent();
         viewer.destroy();
         super.onRemove();
      }
   }
}

