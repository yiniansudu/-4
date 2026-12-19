package controllers
{
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.horse.HorseInfoVo;
   import models.vo.horse.HorseSkillVo;
   import models.vo.players.UpdateVo;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class UpdateHorseListCmd extends SimpleCommand
   {
      
      public function UpdateHorseListCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:HorseInfoVo = null;
         var _loc2_:HorseSkillVo = null;
         var _loc4_:Boolean = false;
         "CMD_UPDATE_HORSELIST";
         var _loc3_:UpdateVo = param1.getBody() as UpdateVo;
         switch(_loc3_.type)
         {
            case 0:
               UserModelManager.getIns().getCurretPlayerInfo().horseListVo.resetHorseRest(_loc3_.data.status);
               _loc5_ = getHorseInfoVoByEntityId(_loc3_.data.entityId);
               _loc5_.horseItemVo.status = _loc3_.data.status;
               break;
            case 1:
               UserModelManager.getIns().getCurretPlayerInfo().horseListVo.removeHorseInfoVoByEntityId(_loc3_.data.entityId);
               break;
            case 2:
               _loc5_ = getHorseInfoVoByEntityId(_loc3_.data.entityId);
               _loc2_ = new HorseSkillVo();
               _loc2_.skillId = _loc3_.data.skillId;
               _loc2_.level = 1;
               _loc5_.horseSkillVos.push(_loc2_);
               facade.sendNotification(Const.NF_LEARN_SKILL,_loc2_.skillId);
               break;
            case 3:
               _loc5_ = getHorseInfoVoByEntityId(_loc3_.data.entityId);
               _loc5_.updateData(_loc3_.data);
         }
         _loc3_.destory();
         _loc3_ = null;
         _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(1) ? true : false;
         facade.sendNotification("nfUpdateHorseList",{
            "uvo":UserModelManager.getIns().playerUserVo1,
            "hashorse":_loc4_
         });
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(2) ? true : false;
            facade.sendNotification("nfUpdateHorseList",{
               "uvo":UserModelManager.getIns().playerUserVo2,
               "hashorse":_loc4_
            });
         }
      }
      
      private function getHorseInfoVoByEntityId(param1:String) : HorseInfoVo
      {
         return UserModelManager.getIns().getCurretPlayerInfo().horseListVo.getHorseInfoVoByEntityId(param1);
      }
   }
}

