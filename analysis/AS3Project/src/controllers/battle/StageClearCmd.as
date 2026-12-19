package controllers.battle
{
   import com.game.engine.utils.SimpleTextLog;
   import models.managers.BattleModelManager;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StageClearCmd extends SimpleCommand
   {
      
      public function StageClearCmd()
      {
         super();
         SimpleTextLog.getIns().log("Const.CMD_STAGE_CLEAR");
         BattleModelManager.getIns().clearCreateMonsterTrigger();
         facade.sendNotification("nfGoToNextScreen");
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLuoHan_ChenShi())
         {
            facade.sendNotification("NF_SHOW_BOTTOM_BUTTON");
         }
      }
   }
}

