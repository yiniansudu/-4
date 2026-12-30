package controllers.battle
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import controllers.UICommnd;
   import controllers.team2.TeamHorseModelManager;
   import flash.utils.clearInterval;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.SoulStoneManager;
   import org.puremvc.as3.interfaces.INotification;
   import viewers.container.BattleMap;
   
   public class MissonCompleteCmd extends UICommnd
   {
      
      public static var sended:Boolean = false;
      
      private var data:Object;
      
      private var result:int;
      
      private var lev:LevelConfigVO;
      
      private var _hasRec:Boolean;
      
      private var _inter:uint;
      
      private var down:int;
      
      public function MissonCompleteCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc8_:Object = null;
         SimpleTextLog.getIns().log2("MissonCompleteCmd");
         if(MissonCompleteCmd.sended)
         {
            return;
         }
         "cmdMissionComplete";
         result = param1.getBody().result;
         down = param1.getBody().down;
         var _loc4_:Number = Number(param1.getBody().time);
         var _loc7_:Number = Number(param1.getBody().hpPer);
         var _loc2_:Number = Number(param1.getBody().mpPer);
         var _loc6_:Number = Number(param1.getBody().hitCombo);
         lev = BattleModelManager.getIns().levelInfo;
         var _loc5_:int = lev.avgClearTime;
         if(TeamHorseModelManager.getIns().isPlaying)
         {
            BehaviorManager.getIns().destroy();
            BuffModelManager.getIns().clearAllBuff();
            BuffSceneManager.getIns().End();
            SoulStoneManager.getIns().clear();
            TeamHorseModelManager.getIns().EndStage(param1.getBody());
            return;
         }
         if(lev.isPK() == false && lev.isQC() == false && lev.isPetPk() == false)
         {
            _loc3_ = true;
            _loc8_ = {
               "res":_loc3_,
               "must":true,
               "callBack":startLoad
            };
            if(param1.getBody().hasOwnProperty("enterW"))
            {
               _loc8_.enterW = param1.getBody().enterW;
            }
            if(lev.isSeaWar())
            {
               if(result == 0)
               {
                  _loc8_.searWarComplete = false;
               }
               else
               {
                  _loc8_.searWarComplete = true;
               }
            }
            facade.sendNotification(Const.CMD_SYNC_DROP,_loc8_);
         }
         data = {
            "result":result,
            "time":_loc4_,
            "hpPer":_loc7_,
            "avgClearTime":_loc5_,
            "hitCombo":_loc6_,
            "mpPer":_loc2_,
            "classType":lev.classType
         };
         if((result == 1 || BattleModelManager.getIns().monsterTotal == 0) && lev.isPetTrain())
         {
            // Pet-training battles do not enter the normal syncDrop/startLoad
            // path. Record the accepted dungeon task at victory time instead.
            LocalServerCopyHandler.finishDungeon({dungeonId:lev.id});
         }
         if(lev.isQC())
         {
            data.uvo1 = param1.getBody().uvo1;
            data.uvo2 = param1.getBody().uvo2;
         }
         else if(lev.isPetTrain())
         {
            data.rewardData = BattleModelManager.getIns().petTrainReward[lev.id];
         }
         BehaviorManager.getIns().destroy();
         BuffModelManager.getIns().clearAllBuff();
         BuffSceneManager.getIns().End();
         SoulStoneManager.getIns().clear();
         MissonCompleteCmd.sended = true;
         if(lev.isPK() || lev.isQC() || lev.isPetPk())
         {
            startLoad();
         }
      }
      
      private function delayCall() : void
      {
         if(!_hasRec)
         {
            facade.sendNotification(Const.CMD_SYNC_DROP,{
               "res":true,
               "callBack":startLoad
            });
         }
         else
         {
            clearInterval(_inter);
         }
      }
      
      public function startLoad() : void
      {
         SimpleTextLog.getIns().log("MissonComplete startLoad: result=" + result + " down=" + down);
         if(GameFrame.getCurrentFrame())
         {
            GameFrame.getCurrentFrame().resume();
         }
         if(result == 1 || BattleModelManager.getIns().monsterTotal == 0)
         {
            lev.Pass();
            if(!_hasRec && lev.isPetPk())
            {
               // Pet-PK victories bypass the normal syncDrop request.
               LocalServerCopyHandler.finishDungeon({dungeonId:lev.id});
            }
         }
         _hasRec = true;
         if(down == 1)
         {
            BattleMap.Ins.startDown();
            return;
         }
         SimpleTextLog.getIns().log("MissonComplete create game over: result=" + result);
         facade.sendNotification("nfMissionComplete",result);
         facade.sendNotification("CMD_CREATE_GAMEOVER",data);
      }
   }
}

