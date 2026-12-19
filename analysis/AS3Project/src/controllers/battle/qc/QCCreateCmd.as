package controllers.battle.qc
{
   import com.game.engine.core.GameFrame;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class QCCreateCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var levo:LevelConfigVO;
      
      public function QCCreateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:Object = null;
         var _loc3_:Array = null;
         super.execute(param1);
         var _loc2_:int = 1013;
         levo = LevelModelManager.getIns().getLevelByID(_loc2_);
         if(!levo)
         {
            throw new Error("找不到副本=" + _loc2_);
         }
         BattleModelManager.getIns().isP2Pk = false;
         if(param1.getType() == "town")
         {
            BattleModelManager.getIns().isP2Pk = true;
            _loc4_ = {};
            _loc4_.maxFrame = 5400;
            _loc4_.playerInfo = [UserModelManager.getIns().playerUserVo1.cloneToObject(),UserModelManager.getIns().playerUserVo2.cloneToObject()];
            _loc3_ = GameData.systemData.readp1SkillKeysSo();
            _loc4_.playerInfo[0].keyBoard = _loc3_;
            _loc4_.playerInfo[0].campId = 1;
            _loc4_.playerInfo[0].ps = 1;
            _loc4_.playerInfo[0].playerId = _loc4_.playerInfo[0].userId;
            _loc3_ = GameData.systemData.readp2SkillKeysSo();
            _loc4_.playerInfo[1].keyBoard = _loc3_;
            _loc4_.playerInfo[1].campId = 2;
            _loc4_.playerInfo[1].ps = 2;
            _loc4_.playerInfo[1].playerId = _loc4_.playerInfo[1].userId + 0;
            _loc4_.randomSeed = {};
            _loc4_.randomSeed.seed1 = 403895615;
            _loc4_.waitFrameNum = 0;
            BattleModelManager.getIns().initQc(_loc4_);
         }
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
         trace("QCCreateCmd");
         facade.sendNotification("CMD_GO_IN_BATTLE");
      }
   }
}

