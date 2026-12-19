package controllers.battle.teams
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class TeamCreateCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var levo:LevelConfigVO;
      
      public function TeamCreateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         super.execute(param1);
         var _loc2_:int = int(param1.getBody().dungeonId);
         levo = LevelModelManager.getIns().getLevelByID(_loc2_);
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
         facade.removeMediator("BattleMapMediator");
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.onStart();
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo1);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.onStart();
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo2);
         }
         UserModelManager.getIns().onStart();
         BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
         BattleModelManager.getIns().levelInfo = levo;
         BattleModelManager.getIns().init();
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
         onC(param1.getBody());
      }
      
      private function onC(param1:Object) : void
      {
         SimpleTextLog.getIns().log("TeamCreateCmd");
         facade.sendNotification("CMD_GO_IN_BATTLE");
         facade.removeMediator("ShowTeamViewMediator");
         facade.removeMediator("TeamViewMediator");
         facade.removeMediator("CreateTeamViewMediator");
      }
   }
}

