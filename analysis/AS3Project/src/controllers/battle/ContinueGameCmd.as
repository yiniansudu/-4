package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import controllers.team2.TeamHorseModelManager;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.MallVo;
   import modules.backPack.model.BackpackModelManager;
   import modules.mall.model.MallModelManager;
   import modules.resurrection.ResurrectionTeamHorseBoss;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ContinueGameCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var useMoney:Boolean;
      
      public function ContinueGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         "CMD_CONTINUE_GAME";
         useMoney = false;
         if(CREATED)
         {
            return;
         }
         var _loc4_:int = UserModelManager.getIns().getCurretPlayerInfo().pMode;
         SimpleTextLog.getIns().log("resurrectionItemNum=" + BackpackModelManager.getIns().resurrectionItemNum,"resurrectionTime=" + BattleModelManager.getIns().resurrectionTime);
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            _loc4_ = 1;
         }
         var _loc5_:MallVo = MallModelManager.getIns().getMallVoByItemId(CommonConfig.resurrectionItem);
         var _loc3_:Boolean = _loc5_.consumeYB * _loc4_ > UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         var _loc2_:Boolean = !_loc3_ && BackpackModelManager.getIns().resurrectionItemNum < 1;
         if(_loc2_)
         {
            _loc2_ = BattleModelManager.getIns().resurrectionTime == -1 || !(BattleModelManager.getIns().resurrectionTime < _loc4_ && BattleModelManager.getIns().resurrectionTime >= 0);
         }
         if(BattleModelManager.getIns().levelInfo.isLegBoss() == false)
         {
            if(VipModelManager.getIns().resurrectionNum < 1)
            {
               if(BackpackModelManager.getIns().resurrectionItemNum < 1 || BattleModelManager.getIns().resurrectionTime < _loc4_ && BattleModelManager.getIns().resurrectionTime >= 0)
               {
                  if(TeamHorseModelManager.getIns().isPlaying)
                  {
                     _loc2_ = false;
                     TeamHorseModelManager.getIns().sendMeDead();
                  }
                  else if(!_loc2_)
                  {
                     facade.sendNotification("cmdMissionComplete",{"result":0});
                  }
                  if(!_loc2_)
                  {
                     return;
                  }
                  useMoney = true;
               }
            }
            else if(BattleModelManager.getIns().levelInfo.freeResurrection == false)
            {
               if(BackpackModelManager.getIns().resurrectionItemNum < 1 || BattleModelManager.getIns().resurrectionTime < _loc4_ && BattleModelManager.getIns().resurrectionTime >= 0)
               {
                  if(TeamHorseModelManager.getIns().isPlaying)
                  {
                     _loc2_ = false;
                     TeamHorseModelManager.getIns().sendMeDead();
                  }
                  else if(!_loc2_)
                  {
                     facade.sendNotification("cmdMissionComplete",{"result":0});
                  }
                  if(!_loc2_)
                  {
                     return;
                  }
                  useMoney = true;
               }
            }
         }
         if(BattleModelManager.getIns().levelInfo.isLegBoss())
         {
            facade.sendNotification("CMD_CREATE_RESURRECTION_IN_LEG_BOSS");
         }
         else
         {
            if(TeamHorseModelManager.getIns().isPlaying)
            {
               new ResurrectionTeamHorseBoss();
               return;
            }
            facade.sendNotification("CMD_CREATE_RESURRECTION",{
               "pNum":3,
               "num":_loc4_,
               "useMoney":useMoney
            });
         }
         CREATED = true;
      }
   }
}

