package controllers
{
   import com.game.engine.core.GameFrame;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.LeagueBossVO;
   import models.vo.RequestVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class CreateLeagueBossCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var levo:LevelConfigVO;
      
      public function CreateLeagueBossCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc10_:WarnBar = null;
         var _loc9_:String = null;
         super.execute(param1);
         if(CREATED)
         {
            return;
         }
         CREATED = true;
         "cmdCreatePkBoss";
         var _loc7_:int = int(param1.getBody().id);
         var _loc6_:int = int(param1.getBody().bossIndex || 1);
         if(_loc7_ == 0)
         {
            _loc7_ = 4001;
         }
         var _loc4_:UserVO = param1.getBody().uservo;
         if(!_loc4_)
         {
            _loc4_ = UserModelManager.getIns().playerUserVo1;
         }
         levo = LevelModelManager.getIns().getLevelByID(_loc7_);
         if(!levo)
         {
            throw new Error("找不到副本=" + _loc7_);
         }
         _loc5_ = levo.getCanEnterByMoney(false);
         if(_loc5_ == true)
         {
            if(UserModelManager.getIns().checkMoney(levo.consumePointTicket) == false)
            {
               onC({"code":-1});
               facade.sendNotification("cmdGoToTown");
               return;
            }
            _loc10_ = CreateComponent.createWarnBar("是否花费" + levo.consumePointTicket + "点卷再次挑战");
            _loc10_.newAddEventListener("sure",onWarnBar);
            _loc10_.newAddEventListener("cancel",onWarnBarCancel);
            return;
         }
         _loc5_ = levo.getCanEnter(true);
         if(!_loc5_)
         {
            if(GameData.playerIsInTown == false)
            {
               facade.sendNotification("cmdGoToTown");
            }
            return;
         }
         var _loc2_:int = 1;
         if(UserModelManager.getIns().playerUserVo1)
         {
            if(_loc4_.ps == UserModelManager.getIns().playerUserVo1.ps)
            {
               UserModelManager.getIns().playerUserVo1.isPKBoss = true;
               UserModelManager.getIns().playerUserVo1.children.isPKBoss = true;
               UserModelManager.getIns().playerUserVo1.onStart();
               UserModelManager.getIns().playerUserVo1.children.onStart();
            }
            else
            {
               UserModelManager.getIns().playerUserVo1.hp = 0;
               UserModelManager.getIns().playerUserVo1.children.hp = 0;
            }
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo1);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            if(_loc4_.ps == UserModelManager.getIns().playerUserVo2.ps)
            {
               UserModelManager.getIns().playerUserVo2.isPKBoss = true;
               UserModelManager.getIns().playerUserVo2.children.isPKBoss = true;
               _loc2_ = 2;
               UserModelManager.getIns().playerUserVo2.onStart();
               UserModelManager.getIns().playerUserVo2.children.onStart();
            }
            else
            {
               UserModelManager.getIns().playerUserVo2.hp = 0;
               UserModelManager.getIns().playerUserVo2.children.hp = 0;
            }
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo2);
         }
         UserModelManager.getIns().onStart();
         LeagueBossVO.getIns().clear();
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
         facade.removeMediator("BattleMapMediator");
         facade.sendNotification("CLOSE_MAIN");
         BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
         BattleModelManager.getIns().levelInfo = levo;
         BattleModelManager.getIns().init();
         _loc9_ = "scene.leagueBossNewHandler.challengeBoss";
         var _loc3_:Object = {
            "pNum":_loc2_,
            "bossIndex":_loc6_
         };
         var _loc8_:RequestVO = new RequestVO(_loc9_,_loc3_,onC);
         _loc8_.allwayCallBack = onC;
         _loc8_.noShowError = true;
         facade.sendNotification("cmdRequestServer",_loc8_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
         CREATED = true;
      }
      
      private function onC(param1:Object) : void
      {
         CREATED = false;
         if(false && GameData.uid == 100)
         {
            param1 = {
               "bossId":80130,
               "bossIndex":1,
               "bossLv":0,
               "endTime":1665713700000,
               "serverTime":1665711558541,
               "code":200
            };
         }
         if(param1.code == 200)
         {
            PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
            facade.removeMediator("BattleMapMediator");
            facade.sendNotification("CLOSE_MAIN");
            BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
            BattleModelManager.getIns().levelInfo = levo;
            BattleModelManager.getIns().init();
            BattleModelManager.getIns().initPkBoss(param1);
            facade.sendNotification("CMD_GO_IN_BATTLE");
         }
         else
         {
            PreloadMediator(facade.retrieveMediator("PreloadMediator")).hide();
            CreateLeagueBossCmd.CREATED = false;
            if(GameData.playerIsInTown == false)
            {
               facade.sendNotification("cmdGoToTown");
            }
            facade.sendNotification("NF_ERROR_MESSAGE",param1.error);
         }
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWarnBar);
         levo.dailyCount = levo.dailyCountMax - 1;
         facade.sendNotification("cmdCreateBattle",levo.id,"-1");
      }
      
      private function onWarnBarCancel(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("cancel",onWarnBarCancel);
         onC({"code":-1});
         facade.sendNotification("cmdGoToTown");
      }
   }
}

