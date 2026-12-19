package modules.pet.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.vo.horse.HorseEquRefineVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import modules.pet.view.refine.PetEquJJ3Mediator;
   import modules.pet.view.refine.PetEquJJMediator;
   import modules.pet.view.refine.PetEquQHMediator;
   import modules.pet.view.refine.PetEquQYXLMediator;
   import modules.pet.view.refine.PetEquXLMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetEquRefineMediator extends Mediator
   {
      
      private var _viewer:PetEquRefineView;
      
      private var container:Sprite;
      
      private var data:Object;
      
      public function PetEquRefineMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetEquRefineView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("OPEN_REFINE_MODULE",onSendMessage);
         initStartupCommand();
      }
      
      protected function initStartupCommand() : void
      {
         facade.registerMediator(new PetEquJJMediator("PET_EQU_JJ_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquQHMediator("PET_EQU_QH_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquXLMediator("PET_EQU_XL_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquQYXLMediator("PET_EQU_QYXL_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquJJ3Mediator("PET_EQU_JJ_3_MEDIATOR",_viewer));
      }
      
      private function onClose(param1:MouseEvent) : void
      {
         facade.sendNotification("PET_EQU_CLOSE");
         _viewer.removeFromParent();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("PET_EQU_CLOSE");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("PET_EQU_QH_OPEN",data);
               break;
            case 1:
               facade.sendNotification("PET_EQU_JJ_OPEN",data);
               break;
            case 2:
               facade.sendNotification("PET_EQU_XL_OPEN",data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PET_EQU_REFINE","UPDATE_EQUIPMENT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ItemVo = null;
         switch(param1.getName())
         {
            case "OPEN_PET_EQU_REFINE":
               container.addChild(_viewer);
               data = param1.getBody();
               checkLevel();
               break;
            case "UPDATE_EQUIPMENT":
               _loc2_ = new ItemVo();
               _loc2_.buildFromObject(param1.getBody());
               data = _loc2_;
         }
      }
      
      private function checkLevel() : void
      {
         var _loc1_:HorseEquRefineVo = ItemVoManager.getIns().getHorseEquRefineVoById(data.id);
         if(data.level >= _loc1_.itemIds.length)
         {
            _viewer.initTabbar(1);
         }
         else
         {
            _viewer.initTabbar(0);
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeMediator("PET_EQU_JJ_MEDIATOR");
         facade.removeMediator("PET_EQU_QH_MEDIATOR");
         facade.removeMediator("PET_EQU_XL_MEDIATOR");
         facade.removeMediator("PET_EQU_QYXL_MEDIATOR");
         facade.removeMediator("PET_EQU_JJ_3_MEDIATOR");
         _viewer.newRemoveEventListener("EQU_REFINE",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

