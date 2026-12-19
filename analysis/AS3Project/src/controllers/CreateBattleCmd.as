package controllers
{
   import com.game.engine.character.ActionState;
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import viewers.PreloadMediator;
   
   public class CreateBattleCmd extends SimpleCommand
   {
      
      public static var CREATED:Boolean = false;
      
      private var levo:LevelConfigVO;
      
      public function CreateBattleCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc5_:Boolean = false;
         var _loc12_:WarnBar = null;
         var _loc11_:int = 0;
         var _loc10_:UserVO = null;
         var _loc4_:UserVO = null;
         var _loc9_:String = null;
         var _loc6_:int = param1.getBody() as int;
         if((GameData.uid == 100 || GameData.uid == 99181269) && _loc6_ == 7)
         {
         }
         if(param1.getType() == "searWar")
         {
            BattleModelManager.getIns().clearCombie();
            UserModelManager.getIns().getShip(1).onStart();
            UserModelManager.getIns().getShip(2).onStart();
            _loc6_ = BattleModelManager.getIns().getCombine().StartDungeonID;
         }
         if(CREATED)
         {
            return;
         }
         "cmdCreateBattle";
         var _loc2_:int = int(param1.getType());
         levo = LevelModelManager.getIns().getLevelByID(_loc6_);
         if(!levo)
         {
            throw new Error("找不到副本=" + _loc6_);
         }
         if(_loc2_ > 0)
         {
            levo.level = _loc2_;
         }
         if(levo.isPetTrain())
         {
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
            _loc12_ = CreateComponent.createWarnBar("是否花费" + levo.consumePointTicket + "点券再次挑战");
            _loc12_.newAddEventListener("sure",onWarnBar);
            _loc12_.newAddEventListener("cancel",onWarnBarCancel);
            return;
         }
         _loc5_ = levo.getCanEnter(true);
         if(_loc2_ == -1)
         {
         }
         if(!_loc5_)
         {
            if(levo.id == 6001)
            {
               facade.sendNotification("cmdGoToTown");
            }
            else if(GameData.playerIsInTown == false)
            {
               facade.sendNotification("cmdGoToTown");
            }
            if(!(_loc2_ == -1 && false && GameData.uid == 100 && levo.isPantao()))
            {
               return;
            }
         }
         PreloadMediator(facade.retrieveMediator("PreloadMediator")).show();
         if(UserModelManager.getIns().playerUserVo1)
         {
            UserModelManager.getIns().playerUserVo1.onStart();
            UserModelManager.getIns().playerUserVo1.isXuWu = false;
            UserModelManager.getIns().playerUserVo1.children.isXuWu = false;
            UserModelManager.getIns().playerUserVo1.resetBuff_hp_mp_per();
            UserModelManager.getIns().playerUserVo1.deadNum = 0;
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo1);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            UserModelManager.getIns().playerUserVo2.onStart();
            UserModelManager.getIns().playerUserVo2.isXuWu = false;
            UserModelManager.getIns().playerUserVo2.children.isXuWu = false;
            UserModelManager.getIns().playerUserVo2.resetBuff_hp_mp_per();
            UserModelManager.getIns().playerUserVo2.deadNum = 0;
            facade.sendNotification("nfChangeRole",UserModelManager.getIns().playerUserVo2);
         }
         UserModelManager.getIns().onStart();
         if(levo.isZuoLu())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.zuolu);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.zuolu);
         }
         else if(levo.isLuoHan_HuanXI())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.huanxi);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.huanxi);
         }
         else if(levo.isLuoHan_JB())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.jubo);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.jubo);
         }
         else if(levo.isYunChuan())
         {
            closeSkill5(UserModelManager.getIns().playerUserVo1);
            closeSkill5(UserModelManager.getIns().playerUserVo2);
         }
         else if(levo.isWYRat())
         {
            closeSkill5(UserModelManager.getIns().playerUserVo1);
            closeSkill5(UserModelManager.getIns().playerUserVo2);
         }
         else if(levo.isLuoHan_TuoTa())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.tuota);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.tuota);
         }
         else if(levo.isLuoHan_JinZuo())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.jinzuo);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.jinzuo);
         }
         else if(levo.isLuoHan_GuoJian())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.guojian);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.guojian);
         }
         else if(levo.isLuoHan_BuDai() || levo.isLuoHan_KanMeng() || levo.isLuoHan_XianLong() || levo.isLuoHan_HuFu() || levo.isLuoHan_TanShou() || levo.isLuoHan_CanMei())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.kanmeng);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.kanmeng);
         }
         else if(levo.isLuoHan_DaXian())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.daxian);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.daxian);
         }
         else if(levo.isLuoHan_BaJiao())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.daxian);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.daxian);
         }
         else if(levo.isLuoHan_ChenShi())
         {
            closeChenShi(UserModelManager.getIns().playerUserVo1,true);
            closeChenShi(UserModelManager.getIns().playerUserVo2,true);
         }
         else if(levo.isLuoHan_XiaoShi())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.xiaoshi);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.xiaoshi);
         }
         else if(levo.isLuoHan_WaEr())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.waer);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.waer);
         }
         if(levo.isDiZan_Baozhu())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.xiaoshi);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.xiaoshi);
         }
         if(levo.isDiZan_BaoYin())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.baoyin);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.baoyin);
         }
         if(levo.isDiZan_TanTuo())
         {
            closeSkill10(UserModelManager.getIns().playerUserVo1,UserModelManager.tantuo);
            closeSkill10(UserModelManager.getIns().playerUserVo2,UserModelManager.tantuo);
         }
         if(levo.isXuMiS())
         {
            BattleModelManager.getIns().InMapNextFunctionString = param1.getType();
         }
         if(levo.closeSkill && levo.closeSkill.length > 0)
         {
            _loc11_ = 0;
            while(_loc11_ < levo.closeSkill.length)
            {
               _loc10_ = UserModelManager.getIns().playerUserVo1;
               if(_loc10_ && int(levo.closeSkill[_loc11_]) == 1)
               {
                  _loc10_.configVo.skills["effect" + (_loc11_ + 1)].closed = true;
                  if(_loc10_.children)
                  {
                     _loc10_.children.configVo.skills["effect" + (_loc11_ + 1)].closed = true;
                  }
               }
               _loc4_ = UserModelManager.getIns().playerUserVo2;
               if(_loc4_ && int(levo.closeSkill[_loc11_]) == 1)
               {
                  _loc4_.configVo.skills["effect" + (_loc11_ + 1)].closed = true;
                  if(_loc4_.children)
                  {
                     _loc4_.children.configVo.skills["effect" + (_loc11_ + 1)].closed = true;
                  }
               }
               _loc11_++;
            }
         }
         _loc9_ = "scene.copyHandler.createSinglePlayerCopy";
         var _loc8_:LevelConfigVO = BattleModelManager.getIns().getCurrLevelConfig();
         var _loc3_:Object = {
            "mid":levo.id,
            "costGem":(_loc2_ == -1 ? 1 : 0)
         };
         var _loc7_:RequestVO = new RequestVO(_loc9_,_loc3_,onC);
         BattleModelManager.getIns().screenTotal = levo.sceneStart.length;
         facade.removeMediator("BattleMapMediator");
         BattleModelManager.getIns().levelInfo = levo;
         levo.fromLevelVo = _loc8_;
         BattleModelManager.getIns().init();
         CREATED = true;
         facade.sendNotification("cmdRequestServer",_loc7_);
         if(GameFrame.stage)
         {
            GameFrame.stage.focus = null;
         }
      }
      
      private function closeSkill10(param1:UserVO, param2:Object) : void
      {
         var _loc5_:int = 0;
         if(!param1)
         {
            return;
         }
         if(param1.children)
         {
            closeSkill10(param1.children,param2);
         }
         var _loc4_:int = param1.charID;
         var _loc3_:Array = param2[_loc4_];
         if(_loc3_ && _loc3_.length > 0)
         {
            _loc5_ = 0;
            while(_loc5_ < _loc3_.length)
            {
               SkillConfigVO(param1.configVo.skills[ActionState.getName(_loc3_[_loc5_])]).closed = true;
               _loc5_++;
            }
         }
      }
      
      private function closeChenShi(param1:UserVO, param2:Boolean = false) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.children)
         {
            closeChenShi(param1.children,param2);
         }
         var _loc3_:int = param1.charID;
         param1.isLuoHan_ChenShi = param2;
         param1.oldAtk = param1.atk;
         closeSkill10(param1,UserModelManager.chenshi);
      }
      
      private function closeSkill5(param1:UserVO) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:int = param1.charID;
         var _loc3_:int = _loc2_;
         SkillConfigVO(param1.configVo.skills["effect1"]).closed = true;
         SkillConfigVO(param1.configVo.skills["effect2"]).closed = true;
         SkillConfigVO(param1.configVo.skills["effect3"]).closed = true;
         SkillConfigVO(param1.configVo.skills["effect4"]).closed = true;
         SkillConfigVO(param1.configVo.skills["effect5"]).closed = true;
         if(param1.children)
         {
            closeSkill5(param1.children);
         }
      }
      
      private function onC(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc4_:int = 0;
         SimpleTextLog.getIns().log2("onC",JSON.stringify(param1));
         if(param1.code != 200)
         {
            levo.fromLevelVo = null;
            PreloadMediator(facade.retrieveMediator("PreloadMediator")).hide();
            _loc2_ = facade.retrieveMediator("TownMapMediator").getViewComponent();
            _loc2_.mouseChildren = _loc2_.mouseEnabled = true;
            CreateBattleCmd.CREATED = false;
            if(GameData.playerIsInTown == false)
            {
               facade.sendNotification("cmdGoToTown");
            }
         }
         else
         {
            BattleModelManager.getIns().setCurrLevelConfig(levo);
            if(param1.gem || param1.gem == 0)
            {
               UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
            }
         }
         var _loc3_:int = -1;
         if(param1.hasOwnProperty("count"))
         {
            _loc3_ = int(param1.count);
         }
         if(param1.hasOwnProperty("itemId") && param1.hasOwnProperty("count"))
         {
            _loc4_ = int(param1.itemId);
            UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc4_,_loc3_);
         }
         else if(param1.hasOwnProperty("itemId") == false && param1.hasOwnProperty("count"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().collectPower = _loc3_;
         }
         facade.sendNotification("NF_CREATE_BATTLE_SUCCESS");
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

