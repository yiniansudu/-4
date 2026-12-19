package modules.pet.view
{
   import flash.display.Sprite;
   import models.vo.RequestVO;
   import models.vo.pet.PetInfoVo;
   import models.vo.players.UpdateVo;
   import modules.pet.model.PetModelManager;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class PetSkillMediator extends Mediator
   {
      
      private var _viewer:PetSkillView;
      
      private var container:Sprite;
      
      public function PetSkillMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new PetSkillView();
         _viewer.newAddEventListener("scene.playerHandler.useItem1",onSendMessage);
         _viewer.newAddEventListener("AO_YI",onSendMessage);
         _viewer.newAddEventListener("OPEN_SKILL_UPGRADE",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:String = null;
         var _loc5_:RequestVO = null;
         var _loc2_:int = 0;
         var _loc6_:PetInfoVo = null;
         if(param1.type == "scene.playerHandler.useItem1")
         {
            _loc3_ = param1.data;
            _loc4_ = PetModelManager.getIns().currentPet.petItemVo.entityId;
            _loc3_.entityId = _loc4_;
            _loc5_ = new RequestVO("scene.animalHandler.usePetProp",_loc3_,backFunction);
         }
         else if(param1.type == "AO_YI")
         {
            _loc5_ = new RequestVO("scene.animalHandler.learnPetSpecialSkill",param1.data,backAoYi);
         }
         else if(param1.type == "OPEN_SKILL_UPGRADE")
         {
            _loc2_ = int(param1.data.skillId);
            _loc6_ = PetModelManager.getIns().currentPet;
            facade.sendNotification("OPEN_SKILL_UPGRADE",{
               "id":_loc2_,
               "vo":_loc6_
            });
            return;
         }
         facade.sendNotification("cmdRequestServer",_loc5_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_PET_SKILL","CLOSE_VIEW","CHANGE_PET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_PET_SKILL":
               container.addChild(_viewer);
               _viewer.update();
               break;
            case "CLOSE_VIEW":
               _viewer.removeFromParent();
               break;
            case "CHANGE_PET":
               if(_viewer.parent)
               {
                  _viewer.update();
               }
         }
      }
      
      private function backFunction(param1:Object) : void
      {
         trace(param1);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.type = 2;
         _loc2_.itemId = param1.itemId;
         _loc2_.num = 1;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.type = 3;
         _loc2_.data = param1.pet;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         facade.sendNotification("CHANGE_PET");
      }
      
      private function backAoYi(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.setItemId(param1.itemId,1,2);
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
         _loc2_ = new UpdateVo();
         _loc2_.type = 4;
         _loc2_.data.entityId = param1.entityId;
         _loc2_.data.skill = param1.skill;
         facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
         facade.sendNotification("CHANGE_PET");
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

