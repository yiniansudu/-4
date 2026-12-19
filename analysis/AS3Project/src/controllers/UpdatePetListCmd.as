package controllers
{
   import models.managers.UserModelManager;
   import models.vo.pet.PetInfoVo;
   import models.vo.pet.PetSkillVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdatePetListCmd extends SimpleCommand
   {
      
      public function UpdatePetListCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:PetInfoVo = null;
         var _loc2_:PetSkillVo = null;
         "CMD_UPDATE_PETLIST";
         var _loc3_:UpdateVo = param1.getBody() as UpdateVo;
         switch(_loc3_.type)
         {
            case 0:
               UserModelManager.getIns().getCurretPlayerInfo().petListVo.resetPetRest(_loc3_.data.status);
               _loc4_ = getPetInfoVoByEntityId(_loc3_.data.entityId);
               _loc4_.petItemVo.status = _loc3_.data.status;
               break;
            case 1:
               UserModelManager.getIns().getCurretPlayerInfo().petListVo.removePetInfoVoByEntityId(_loc3_.data.entityId);
               break;
            case 2:
               _loc4_ = getPetInfoVoByEntityId(_loc3_.data.entityId);
               _loc2_ = new PetSkillVo();
               _loc2_.skillId = _loc3_.data.skillId;
               _loc2_.level = 1;
               _loc4_.petSkillVos.push(_loc2_);
               break;
            case 3:
               _loc4_ = getPetInfoVoByEntityId(_loc3_.data.entityId);
               _loc4_.updateData(_loc3_.data);
               break;
            case 4:
               _loc4_ = getPetInfoVoByEntityId(_loc3_.data.entityId);
               _loc2_ = new PetSkillVo();
               _loc2_.skillId = _loc3_.data.skill.skillId;
               _loc2_.level = _loc3_.data.skill.level;
               _loc2_.type = _loc3_.data.skill.type;
               _loc4_.petSkillVos.unshift(_loc2_);
         }
         _loc3_.destory();
         _loc3_ = null;
      }
      
      private function getPetInfoVoByEntityId(param1:String) : PetInfoVo
      {
         return UserModelManager.getIns().getCurretPlayerInfo().petListVo.getPetInfoVoByEntityId(param1);
      }
   }
}

