package controllers.battle
{
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.HorseVO;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.entitys.horses.HorseEntity;
   
   public class RoleExitHorseCmd extends BattleCommand
   {
      
      "cmdRoleExitHorse";
      
      public function RoleExitHorseCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "cmdRoleExitHorse";
         var _loc2_:HorseEntity = param1.getBody().oldEntity as HorseEntity;
         var _loc3_:HorseVO = _loc2_.userVo as HorseVO;
         facade.sendNotification("nfChangeRole",_loc3_.parent);
         facade.sendNotification("NF_CHANGE_PLAYER_TYPE",_loc3_.parent);
         if(_loc3_.hosrseInfo)
         {
            _loc3_.hosrseInfo.horseConfigVo.fatigue = _loc3_.hosrseInfo.horseConfigVo.fatigueMax;
         }
         _loc3_.parent.currentHorser = null;
         _loc3_.parent.x = _loc2_.position.x;
         _loc3_.parent.y = _loc2_.position.y - 100;
         BuffModelManager.getIns().removeEntityBuffs(_loc3_.entitieId);
         BattleModelManager.getIns().removeEntityByUid(_loc2_.Id,true);
         if(getBattleMap())
         {
            getBattleMap().roleExitHorse(_loc2_);
         }
         facade.sendNotification(Const.NF_UPDATE_KEY_SET);
      }
   }
}

