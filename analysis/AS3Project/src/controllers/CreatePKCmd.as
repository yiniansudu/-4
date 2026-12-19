package controllers
{
   import com.game.engine.core.GameFrame;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.proxys.ArenaChallengeProxy;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class CreatePKCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var levo:LevelConfigVO;
      
      public function CreatePKCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:WarnBar = null;
         var _loc4_:String = null;
         super.execute(param1);
         if(CREATED)
         {
            return;
         }
         CREATED = true;
         "cmdCreatePKBattle";
         var _loc3_:int = 1006;
         if(param1.getBody() && param1.getBody().pkSelf)
         {
            _loc3_ = 1032;
         }
         levo = LevelModelManager.getIns().getLevelByID(_loc3_);
         if(!levo)
         {
            throw new Error("找不到副本=" + _loc3_);
         }
         _loc2_ = levo.getCanEnterByMoney(false);
         if(_loc2_ == true)
         {
            if(UserModelManager.getIns().checkMoney(levo.consumePointTicket) == false)
            {
               onC({"code":-1});
               facade.sendNotification("cmdGoToTown");
               return;
            }
            _loc5_ = CreateComponent.createWarnBar("是否花费" + levo.consumePointTicket + "点卷再次挑战");
            _loc5_.newAddEventListener("sure",onWarnBar);
            _loc5_.newAddEventListener("cancel",onWarnBarCancel);
            return;
         }
         _loc2_ = levo.getCanEnter(true);
         if(!_loc2_)
         {
            if(GameData.playerIsInTown == false)
            {
               facade.sendNotification("cmdGoToTown");
            }
            return;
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
         _loc4_ = "scene.copyHandler.enterArena";
         BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
         BattleModelManager.getIns().levelInfo = levo;
         BattleModelManager.getIns().init();
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
         onC(param1.getBody());
         CREATED = true;
      }
      
      private function onC(param1:Object) : void
      {
         var _loc2_:String = null;
         if(param1.hasOwnProperty("pkSelf"))
         {
            _loc2_ = "1";
            if(!facade.hasProxy("ArenaChallenge"))
            {
               facade.registerProxy(new ArenaChallengeProxy());
            }
            BattleModelManager.getIns().initPkSelf();
            facade.sendNotification("CMD_GO_IN_BATTLE");
            return;
         }
         BattleModelManager.getIns().initPk(param1.playerData,param1.pkPlayerpData,param1);
         facade.sendNotification("CMD_GO_IN_BATTLE");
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

