package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import controllers.battle.qc.QCOnServerFrame;
   import controllers.battle.teams.TeamReceiveServerFrame;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.DragonResourceManager;
   import models.managers.ManResourceManager;
   import models.managers.SoulStoneManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GoToTownCmd extends SimpleCommand
   {
      
      public static var gotoMenu:Boolean;
      
      public function GoToTownCmd()
      {
         super();
         "cmdGoToTown";
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc3_:UserVO = null;
         var _loc2_:UserVO = null;
         var _loc9_:Boolean = false;
         var _loc7_:String = null;
         super.execute(param1);
         if(param1.getBody() && param1.getBody().hasOwnProperty("gotoMenu"))
         {
            GoToTownCmd.gotoMenu = param1.getBody().gotoMenu;
         }
         var _loc5_:Boolean = false;
         if(param1.getBody() && param1.getBody().hasOwnProperty("backToMenu"))
         {
            _loc5_ = Boolean(param1.getBody().backToMenu);
         }
         var _loc10_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         if(_loc10_ && _loc10_.isCanEquMagicWeapon() == false)
         {
            _loc6_ = 0;
            while(_loc6_ < GoInBattleCmd.OLD_MAN_RESOURCE.length)
            {
               _loc4_ = GoInBattleCmd.OLD_MAN_RESOURCE[_loc6_].mids;
               _loc8_ = 0;
               while(_loc8_ < _loc4_.length)
               {
                  ManResourceManager.getIns().disposeMonster(_loc4_[_loc8_]);
                  _loc8_++;
               }
               _loc6_++;
            }
            GoInBattleCmd.OLD_MAN_RESOURCE = [];
         }
         QCOnServerFrame.FRAMES.length = 0;
         TeamReceiveServerFrame.FRAMES.length = 0;
         BuffModelManager.getIns().clearAllBuff();
         SoulStoneManager.getIns().clear();
         BuffSceneManager.getIns().End();
         BattleModelManager.getIns().init();
         BattleModelManager.getIns().clearCombie();
         BattleModelManager.getIns().isOnLine = false;
         BattleModelManager.getIns().isTeam = false;
         AssetManager.getIns().clearBattle();
         DragonResourceManager.getIns().disposeBattleUrl();
         facade.removeMediator("BattleMapMediator");
         facade.sendNotification("nfGoToTown");
         if(UserModelManager.getIns().playerUserVo1)
         {
            _loc3_ = UserModelManager.getIns().playerUserVo1.getRootUservo();
            _loc3_.onStart();
            resetUserPk(_loc3_);
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            _loc2_ = UserModelManager.getIns().playerUserVo2.getRootUservo();
            _loc2_.onStart();
            resetUserPk(_loc2_);
         }
         UserModelManager.getIns().onStart();
         BattleModelManager.getIns().setCurrLevelConfig(null);
         GameData.playerIsInTown = true;
         SimpleTextLog.getIns().log2("backToMenu=",_loc5_);
         if(_loc10_)
         {
            if(_loc10_.fromLevelVo)
            {
               SimpleTextLog.getIns().log2("levInfo.fromLevelVo.name=",_loc10_.fromLevelVo.name);
            }
            _loc9_ = false;
            if(_loc10_.isMiJing || _loc10_.isMiJingHard)
            {
               _loc7_ = "soulMap";
               _loc9_ = true;
            }
            if(_loc10_.isLuoHan_BaJiao() || _loc10_.isLuoHan_BuDai() || _loc10_.isLuoHan_CanMei() || _loc10_.isLuoHan_DaXian() || _loc10_.isLuoHan_GuoJian() || _loc10_.isLuoHan_HuanXI() || _loc10_.isLuoHan_HuFu() || _loc10_.isLuoHan_JB() || _loc10_.isLuoHan_JinZuo() || _loc10_.isLuoHan_KanMeng() || _loc10_.isLuoHan_TanShou() || _loc10_.isLuoHan_TuoTa() || _loc10_.isLuoHan_XianLong() || _loc10_.isLuoHan_ChenShi() || _loc10_.isLuoHan_XiaoShi() || _loc10_.isLuoHan_WaEr() || _loc10_.isLegBoss())
            {
               _loc9_ = true;
            }
            if(!_loc5_ && _loc10_ && _loc10_.fromLevelVo && _loc10_.fromLevelVo.isXuMiS())
            {
               _loc9_ = true;
               if(_loc9_)
               {
                  facade.sendNotification("cmdCreateBattle",1004,_loc7_);
               }
            }
            else if(!_loc5_)
            {
               if(_loc9_)
               {
                  facade.sendNotification("cmdCreateBattle",1004,_loc7_);
               }
               BattleModelManager.getIns().setCurrPlayerPos(null);
            }
            _loc10_.fromLevelVo = null;
            if(!_loc9_ && _loc10_ && _loc10_.id == 46 && _loc10_.firstPass)
            {
               _loc10_.oldPass = 1;
               facade.sendNotification("CMD_CREATE_MODULE",null,"tiShenTuJian");
            }
         }
      }
      
      private function resetUserPk(param1:UserVO) : void
      {
         param1.isPk = false;
         param1.isPKBoss = false;
         param1.isPKBoss = false;
         param1.isTeam = false;
         param1.isTeamMe = false;
         param1.changeCD = 0;
         param1.resetBuff_hp_mp_per();
         if(param1.children)
         {
            resetUserPk(param1.children);
         }
         if(param1.children2)
         {
            resetUserPk(param1.children2);
         }
      }
   }
}

