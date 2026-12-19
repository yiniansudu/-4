package modules.pet
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.players.UpdateVo;
   import modules.MediatorBasic;
   import modules.pet.model.PetModelManager;
   import modules.pet.view.AttributeResetMediator;
   import modules.pet.view.PetEquRefineMediator;
   import modules.pet.view.PetEquipMediator;
   import modules.pet.view.PetFeedMediator;
   import modules.pet.view.PetFosterMediator;
   import modules.pet.view.PetSkillMediator;
   import modules.pet.view.RenameMediator;
   import modules.pet.view.refine.PetSkillUpgradeMediator;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PetMediator extends MediatorBasic
   {
      
      private var _viewer:PetModule;
      
      private var petStatus:int;
      
      public function PetMediator(param1:String = null, param2:Object = null)
      {
         NAME = "PetMediator";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         _viewer = viewComponent as PetModule;
         super.onRegister();
         _viewer.getBtn("btn_close").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jh").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cjh").addEventListener("click",onSendMessage);
         _viewer.getBtn("btn_gm").addEventListener("click",onSendMessage);
         _viewer.addEventListener("complete",onSendMessage2);
         _viewer.backFunction = changePetHandler;
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerMediator(new PetSkillMediator("PET_SKILL_MEDIATOR",_viewer));
         facade.registerMediator(new PetFeedMediator("PET_FEED_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquipMediator("PET_EQUIP_MEDIATOR",_viewer));
         facade.registerMediator(new PetFosterMediator("PET_FOSTER_MEDIATOR",_viewer));
         facade.registerMediator(new PetEquRefineMediator("PET_EQU_REFINE_MEDIATOR",_viewer));
         facade.registerMediator(new RenameMediator("RENAME_MEDIATOR",_viewer,"pet"));
         facade.registerMediator(new AttributeResetMediator("ATTRIBUTE_MEDIATOR",_viewer,"pet"));
         facade.registerMediator(new PetSkillUpgradeMediator("SKILL_UPGRADE_MEDIATOR",_viewer,"pet"));
         facade.sendNotification("OPEN_PET_SKILL");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "CHANGE_PET":
               _viewer.updateProperty();
               _viewer.playExp();
               if(_loc2_ == "evolve")
               {
                  _viewer.update(2);
                  _viewer.playMcEffect();
               }
               break;
            case "NF_SECOND_PASSWORD_COMPLETE":
               if(_loc2_.hasOwnProperty("isFree"))
               {
                  sendFree();
               }
               break;
            case "UPDATE_PROPERTY":
            case "ATTRIBUTE_COMPLETE":
               _viewer.updateProperty();
               UserModelManager.getIns().updatePet();
               break;
            case "RENAME_COMPLETE":
               _viewer.updateName(String(_loc2_));
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CHANGE_PET","NF_SECOND_PASSWORD_COMPLETE","UPDATE_PROPERTY","RENAME_COMPLETE","ATTRIBUTE_COMPLETE"];
      }
      
      private function changePetHandler() : void
      {
         facade.sendNotification("CHANGE_PET");
      }
      
      private function onSendMessage(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:Object = null;
         var _loc5_:RequestVO = null;
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         switch(_loc2_.name)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_jh":
               _loc4_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
               _loc3_ = {"entityId":_loc4_};
               petStatus = PetModelManager.getIns().currentPet.petItemVo.status;
               _loc5_ = new RequestVO("scene.animalHandler.petEvolution",_loc3_,onFightEvolutionPet);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case "btn_cjh":
               _loc4_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
               _loc3_ = {"entityId":_loc4_};
               petStatus = PetModelManager.getIns().currentPet.petItemVo.status;
               _loc5_ = new RequestVO("scene.animalHandler.petSpecialEvolution",_loc3_,onFightEvolutionPet);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case "btn_gm":
               facade.sendNotification("OPEN_RENAME",PetModelManager.getIns().currentPet.petItemVo);
         }
      }
      
      private function onSendMessage2(param1:Event) : void
      {
         var _loc4_:String = null;
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc5_:RequestVO = null;
         var _loc6_:WarnBar = null;
         switch(_viewer.tabBarIndex)
         {
            case 0:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_PET_SKILL");
               break;
            case 1:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_PET_FEED");
               break;
            case 2:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_PET_EQUIP");
               break;
            case 3:
               _loc4_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
               _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().pNum;
               _loc3_ = {
                  "entityId":_loc4_,
                  "pNum":_loc2_
               };
               petStatus = _loc2_;
               _loc5_ = new RequestVO("scene.animalHandler.fightPet",_loc3_,onFightRestPet);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case 4:
               _loc4_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
               _loc2_ = PetModelManager.getIns().currentPet.petItemVo.status;
               _loc3_ = {
                  "entityId":_loc4_,
                  "pNum":_loc2_
               };
               petStatus = _loc2_;
               _loc5_ = new RequestVO("scene.animalHandler.restPet",_loc3_,onFightRestPet);
               facade.sendNotification("cmdRequestServer",_loc5_);
               break;
            case 5:
               if(PetModelManager.getIns().currentPet.petItemVo.status > 0)
               {
                  CreateComponent.createAutoWarnBar("",3,61);
                  return;
               }
               if(PetModelManager.getIns().currentPet.petItemVo.lock > 0)
               {
                  CreateComponent.createAutoWarnBar("锁定宠物无法放生，请先解锁");
                  return;
               }
               _loc6_ = CreateComponent.createWarnBar("",62);
               _loc6_.newAddEventListener("sure",onWanrBar);
               break;
            case 6:
               facade.sendNotification("CLOSE_VIEW");
               facade.sendNotification("OPEN_PET_FOSTER");
         }
      }
      
      private function onWanrBar(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWanrBar);
         _loc2_.dispose();
         _loc2_ = null;
         if(UserModelManager.getIns().getRootPlayInfo().isPassword == 2)
         {
            facade.sendNotification("CMD_SECOND_PASSWORD",{"isFree":true},"input");
            return;
         }
         sendFree();
      }
      
      private function sendFree() : void
      {
         var _loc2_:String = PetModelManager.getIns().currentPet.petItemVo.entityId;
         var _loc1_:Object = {"entityId":_loc2_};
         var _loc3_:RequestVO = new RequestVO("scene.animalHandler.freePet",_loc1_,onFreePet);
         facade.sendNotification("cmdRequestServer",_loc3_);
      }
      
      private function onFightRestPet(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 0;
         _loc2_.data.entityId = param1.entityId;
         _loc2_.data.status = param1.status;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         _viewer.update(0);
         if(petStatus > 0)
         {
            facade.sendNotification("nfAddNewPet",{"pNum":petStatus});
         }
      }
      
      private function onFreePet(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 1;
         _loc2_.data.entityId = param1.entityId;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         if(UserModelManager.getIns().getCurretPlayerInfo().petListVo.petInfoVos.length > 0)
         {
            _viewer.update(1);
            changePetHandler();
         }
         else
         {
            removeMySelf();
         }
      }
      
      private function onFightEvolutionPet(param1:Object) : void
      {
         _viewer.playMcEffect();
         CreateComponent.createAutoWarnBar("进化成功");
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.pet;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         _viewer.update(2);
         changePetHandler();
         if(param1.itemId)
         {
            _loc2_.type = 2;
            _loc2_.itemId = param1.item;
            _loc2_.num = 1;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         }
         if(petStatus > 0)
         {
            facade.sendNotification("nfAddNewPet",{"pNum":petStatus});
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_jh").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_cjh").removeEventListener("click",onSendMessage);
         _viewer.getBtn("btn_gm").removeEventListener("click",onSendMessage);
         _viewer.removeEventListener("complete",onSendMessage2);
         _viewer.destroy();
         facade.removeMediator("PET_SKILL_MEDIATOR");
         facade.removeMediator("PET_FEED_MEDIATOR");
         facade.removeMediator("PET_EQUIP_MEDIATOR");
         facade.removeMediator("PET_FOSTER_MEDIATOR");
         facade.removeMediator("PET_EQU_REFINE_MEDIATOR");
         facade.removeMediator("RENAME_MEDIATOR");
         facade.removeMediator("ATTRIBUTE_MEDIATOR");
         facade.removeMediator("SKILL_UPGRADE_MEDIATOR");
         super.onRemove();
      }
   }
}

