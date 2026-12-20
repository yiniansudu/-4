package controllers
{
   import com.ywxgame.controllers.CheckModuleNoticeCmd;
   import com.ywxgame.controllers.FastBuyItemCmd;
   import controllers.battle.AddMonsterCmd;
   import controllers.battle.BuffAddCmd;
   import controllers.battle.BuffChangeCmd;
   import controllers.battle.BuffDelCmd;
   import controllers.battle.BuffStackAddCmd;
   import controllers.battle.BuffStackDelCmd;
   import controllers.battle.CatchHorseCmd;
   import controllers.battle.CatchHorseCompleteCmd;
   import controllers.battle.CatchPetCmd;
   import controllers.battle.CatchPetCompleteCmd;
   import controllers.battle.ChangeProfessionCmd;
   import controllers.battle.ClearAllMonster;
   import controllers.battle.ContinueGameCmd;
   import controllers.battle.CreateMonsterTriggerCmd;
   import controllers.battle.DirectRevivePlayerCmd;
   import controllers.battle.DropItemCmd;
   import controllers.battle.EnterGatewayCmd;
   import controllers.battle.EntityDeadCmd;
   import controllers.battle.ItemDestoryCmd;
   import controllers.battle.MissonCompleteCmd;
   import controllers.battle.PauseResumeGameCmd;
   import controllers.battle.PickUpBattleBoxCmd;
   import controllers.battle.PickUpDropItemCmd;
   import controllers.battle.RecordExceptionCmd;
   import controllers.battle.RefreshRecordTimeCmd;
   import controllers.battle.RevivePlayerCmd;
   import controllers.battle.RoleEnterHorseCmd;
   import controllers.battle.RoleExitHorseCmd;
   import controllers.battle.SlowPlayCmd;
   import controllers.battle.StageClearCmd;
   import controllers.battle.UseSummonItemCmd;
   import controllers.battle.pk.PKBossSendDamageCmd;
   import controllers.battle.qc.QCAnswerInviteCmd;
   import controllers.battle.qc.QCBattleExitCmd;
   import controllers.battle.qc.QCCreateCmd;
   import controllers.battle.qc.QCInvitePlayerCmd;
   import controllers.battle.qc.QCLoginServerCmd;
   import controllers.battle.qc.QCOnInviteCmd;
   import controllers.battle.qc.QCOnServerFrame;
   import controllers.battle.qc.QCSendKey;
   import controllers.battle.qc.QCStartCmd;
   import controllers.battle.teams.CreateTeamCmd;
   import controllers.battle.teams.CreateTeamOkCmd;
   import controllers.battle.teams.ShowTeamCmd;
   import controllers.battle.teams.TeamCreateCmd;
   import controllers.battle.teams.TeamLoginServerCmd;
   import controllers.battle.teams.TeamOperateCmd;
   import controllers.battle.teams.TeamReceiveServerFrame;
   import controllers.battle.yaoyuan.LandLockCmd;
   import controllers.battle.yaoyuan.LandOperateCmd;
   import controllers.battle.yaoyuan.LandSeedCmd;
   import controllers.battle.yaoyuan.LandStorageCmd;
   import controllers.battle.yaoyuan.LandWaterCmd;
   import controllers.createModule.CreateAchieveCmd;
   import controllers.createModule.CreateActivityCmd;
   import controllers.createModule.CreateArenaCmd;
   import controllers.createModule.CreateArenaRankCmd;
   import controllers.createModule.CreateBackPackCmd;
   import controllers.createModule.CreateBlessCmd;
   import controllers.createModule.CreateBodyStrongCmd;
   import controllers.createModule.CreateChatCmd;
   import controllers.createModule.CreateChatPrivateCmd;
   import controllers.createModule.CreateCollectCmd;
   import controllers.createModule.CreateDragonBoatCmd;
   import controllers.createModule.CreateEveryDayActiveCmd;
   import controllers.createModule.CreateFashionTranCmd;
   import controllers.createModule.CreateGameHelpCmd;
   import controllers.createModule.CreateGameOverCmd;
   import controllers.createModule.CreateGmCmd;
   import controllers.createModule.CreateGroupForumCmd;
   import controllers.createModule.CreateHardCopyCmd;
   import controllers.createModule.CreateHorseCmd;
   import controllers.createModule.CreateIntegralActivityCmd;
   import controllers.createModule.CreateLockCloudCmd;
   import controllers.createModule.CreateLoginGiftCmd;
   import controllers.createModule.CreateMagicweaponCmd;
   import controllers.createModule.CreateMallCmd;
   import controllers.createModule.CreateMazeCmd;
   import controllers.createModule.CreateMazeTwoCmd;
   import controllers.createModule.CreateMidAutumnCmd;
   import controllers.createModule.CreateMillionCmd;
   import controllers.createModule.CreateModuleCmd;
   import controllers.createModule.CreateMoreManBattleCmd;
   import controllers.createModule.CreateNewPlayCmd;
   import controllers.createModule.CreateNewPlayCompleteCmd;
   import controllers.createModule.CreateNewYearSignCmd;
   import controllers.createModule.CreateNextCopyNoticeCmd;
   import controllers.createModule.CreateNoticeCmd;
   import controllers.createModule.CreateNpcTalkCmd;
   import controllers.createModule.CreatePersonCmd;
   import controllers.createModule.CreatePetCmd;
   import controllers.createModule.CreatePetEquipCmd;
   import controllers.createModule.CreatePetPkCmd;
   import controllers.createModule.CreatePetTrainCmd;
   import controllers.createModule.CreateQuestionCmd;
   import controllers.createModule.CreateRechargeCmd;
   import controllers.createModule.CreateRefineCmd;
   import controllers.createModule.CreateResurrectionCmd;
   import controllers.createModule.CreateResurrectionInLegBossCmd;
   import controllers.createModule.CreateSailingCmd;
   import controllers.createModule.CreateShopCmd;
   import controllers.createModule.CreateSignInCmd;
   import controllers.createModule.CreateSkillCmd;
   import controllers.createModule.CreateSmallHelpCmd;
   import controllers.createModule.CreateStoneJoinMeltCmd;
   import controllers.createModule.CreateSwordCmd;
   import controllers.createModule.CreateSystemSetCmd;
   import controllers.createModule.CreateTaskCmd;
   import controllers.createModule.CreateTeacherStudentCmd;
   import controllers.createModule.CreateTenWaterCmd;
   import controllers.createModule.CreateThemeFightCmd;
   import controllers.createModule.CreateTimeBoatCmd;
   import controllers.createModule.CreateTitleCmd;
   import controllers.createModule.CreateUnionBossCmd;
   import controllers.createModule.CreateUnionCmd;
   import controllers.createModule.CreateUnionDecorateCmd;
   import controllers.createModule.CreateUnionRedpacketCmd;
   import controllers.createModule.CreateVipCmd;
   import controllers.createModule.CreateWarehouseCmd;
   import controllers.createModule.CreateWhacAMoleCmd;
   import controllers.createModule.CreateWingCmd;
   import controllers.createModule.CreateYuanXiaoCmd;
   import controllers.createModule.OpenModuleCmd;
   import controllers.scene.EnterRecordCmd;
   import controllers.scene.EnterSceneCmd;
   import controllers.xms.MutilPlayerMapInvitePkCmd;
   import controllers.xms.MutilPlayerMapOperationCmd;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.constants.Const;
   import models.proxys.BuffProxy;
   import models.proxys.CommonProxy;
   import models.proxys.DungeonItemProxy;
   import models.proxys.DungeonRoleProxy;
   import models.proxys.FashionEffectsProxy;
   import models.proxys.FightAttributeProxy;
   import models.proxys.ItemProxy;
   import models.proxys.LevelConfigProxy;
   import models.proxys.MAIProxy;
   import models.proxys.ModuleInitDataProxy;
   import models.proxys.MonsterProxy;
   import models.proxys.ResourceProxy;
   import models.proxys.RoleProxy;
   import models.proxys.SkillProxy;
   import models.proxys.SummerSurfingProxy;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import modules.controllers.PropFlyPackCmd;
   import modules.effect.EffectMediator;
   import modules.union.model.UnionListProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class InitGameCmd extends SimpleCommand
   {
      
      public static var isInit:Boolean;

      private static const STARTUP_PAUSE_MS:int = 120;
      
      public function InitGameCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         trace("InitGameCmd");
         facade.registerCommand("cmdGoToTown",GoToTownCmd);
         facade.registerCommand("cmdCreateBattle",CreateBattleCmd);
         facade.registerCommand("cmdCreatePKBattle",CreatePKCmd);
         facade.registerCommand("CMD_CREATE_PET_PK_BATTLE",CreatePETPKCmd);
         facade.registerCommand("CMD_GO_IN_BATTLE",GoInBattleCmd);
         facade.registerCommand("cmdServerPushMessage",ServerPushMessageCmd);
         facade.registerCommand("cmdPauseResumeGame",PauseResumeGameCmd);
         facade.registerCommand("cmdStageClear",StageClearCmd);
         facade.registerCommand("cmdEntityDead",EntityDeadCmd);
         facade.registerCommand("createMonsterTrigger",CreateMonsterTriggerCmd);
         facade.registerCommand("addMonster",AddMonsterCmd);
         facade.registerCommand("cmdRoleEnterHorse",RoleEnterHorseCmd);
         facade.registerCommand("cmdRoleExitHorse",RoleExitHorseCmd);
         facade.registerCommand("enterGateway",EnterGatewayCmd);
         facade.registerCommand("cmdBuffAdd",BuffAddCmd);
         facade.registerCommand("cmdBuffStackAdd",BuffStackAddCmd);
         facade.registerCommand("cmdBuffStackDel",BuffStackDelCmd);
         facade.registerCommand("cmdBuffDel",BuffDelCmd);
         facade.registerCommand("cmdBuffChange",BuffChangeCmd);
         facade.registerCommand("cmdCatchHorse",CatchHorseCmd);
         facade.registerCommand("cmdCatchPet",CatchPetCmd);
         facade.registerCommand("cmdCatchHorseComplete",CatchHorseCompleteCmd);
         facade.registerCommand("CMD_CATCH_PET_COMPLETE",CatchPetCompleteCmd);
         facade.registerCommand("cmdSlowPlay",SlowPlayCmd);
         facade.registerCommand("cmdClickNpc",ClickNPcCmd);
         facade.registerCommand("cmdItemDestroy",ItemDestoryCmd);
         facade.registerCommand("cmdDropItem",DropItemCmd);
         facade.registerCommand(Const.CMD_SYNC_DROP,SyncDropCmd);
         facade.registerCommand("cmdPickUpDropItem",PickUpDropItemCmd);
         facade.registerCommand("cmdMissionComplete",MissonCompleteCmd);
         facade.registerCommand("CMD_CONTINUE_GAME",ContinueGameCmd);
         facade.registerCommand("PICK_UP_BATTLE_BOX",PickUpBattleBoxCmd);
         facade.registerCommand("cmdUseProp",UsePorpCmd);
         facade.registerCommand("cmdSellProp",SellPorpCmd);
         facade.registerCommand("cmdEquipProp",EquipPropCmd);
         // The original command sends online telemetry and has no local side effects.
         // Keep it unregistered so a rejected request cannot interrupt item updates.
         facade.registerCommand("cmdLoginServer",LoginServerCmd);
         facade.registerCommand("cmdCloseServer",CloseServerCmd);
         facade.registerCommand("cmdLoginInServer",LoginInCmd);
         facade.registerCommand("cmdRequestServer",RequestServerCmd);
         facade.registerCommand("cmdEnterRecord",EnterRecordCmd);
         facade.registerCommand("cmdEnterScene",EnterSceneCmd);
         facade.registerCommand("cmdStartGame",StartGameCmd);
         facade.registerCommand("CMD_REFRESH_RECORD_TIME",RefreshRecordTimeCmd);
         facade.registerCommand("CMD_CODE_ERROR",CodeErrorCmd);
         facade.registerCommand("CMD_UPDATE_PLAYERINFOVO",UpdatePlayerInfoVoCmd);
         facade.registerCommand("CMD_UPDATE_BACKPACK",UpdateBackpackCmd);
         facade.registerCommand("CMD_UPDATE_HORSELIST",UpdateHorseListCmd);
         facade.registerCommand("CMD_UPDATE_PETLIST",UpdatePetListCmd);
         facade.registerCommand("CMD_UPDATE_EXP",UpdateExpCmd);
         facade.registerCommand("CMD_GET_REWARD",GetRewardCmd);
         facade.registerCommand("CMD_ADD_REMOVE_ITEM",AddRemoveItemCmd);
         facade.registerCommand("CMD_SHOW_ITEM",ShowItemCmd);
         facade.registerCommand("CMD_REMOVE_PROP",RemovePropCmd);
         facade.registerCommand("CMD_MODULE_DATA_REQUEST",UseModuleDataCmd);
         facade.registerCommand("CMD_PROP_FLY_PACK",PropFlyPackCmd);
         facade.registerCommand("CMD_SECOND_PASSWORD",SecondPassWordCmd);
         facade.registerCommand("CMD_SAVE_BITMAP",SaveBitmapCmd);
         facade.registerCommand("CMD_CREATE_NEW_PLAY",CreateNewPlayCmd);
         facade.registerCommand("CMD_CREATE_NEW_PLAY_COMPLETE",CreateNewPlayCompleteCmd);
         facade.registerCommand("CMD_CREATE_BACKPACK",CreateBackPackCmd);
         facade.registerCommand("CMD_CREATE_SKILL",CreateSkillCmd);
         facade.registerCommand("CMD_CREATE_HORSE",CreateHorseCmd);
         facade.registerCommand("CMD_CREATE_MAGICWEAPON",CreateMagicweaponCmd);
         facade.registerCommand("CMD_CREATE_REFINE",CreateRefineCmd);
         facade.registerCommand("CMD_CREATE_GAMEOVER",CreateGameOverCmd);
         facade.registerCommand("CMD_CREATE_SYSTEMSET",CreateSystemSetCmd);
         facade.registerCommand("CMD_CREATE_PET",CreatePetCmd);
         facade.registerCommand("CMD_CREATE_TASK",CreateTaskCmd);
         facade.registerCommand("CMD_CREATE_ACTIVITY",CreateActivityCmd);
         facade.registerCommand("CMD_CREATE_MALL",CreateMallCmd);
         facade.registerCommand("CMD_CREATE_GAMEHELP",CreateGameHelpCmd);
         facade.registerCommand("CMD_CREATE_UNION",CreateUnionCmd);
         facade.registerCommand("CMD_CREATE_CHAT",CreateChatCmd);
         facade.registerCommand("CMD_CREATE_TITLE",CreateTitleCmd);
         facade.registerCommand("CMD_CREATE_NEXT_COPY_NOTICE",CreateNextCopyNoticeCmd);
         facade.registerCommand("CMD_CREATE_SHOP",CreateShopCmd);
         facade.registerCommand("CMD_CREATE_ARENA",CreateArenaCmd);
         facade.registerCommand("CMD_CREATE_VIP",CreateVipCmd);
         facade.registerCommand("CMD_CREATE_RESURRECTION",CreateResurrectionCmd);
         facade.registerCommand("CMD_CREATE_RESURRECTION_IN_LEG_BOSS",CreateResurrectionInLegBossCmd);
         facade.registerCommand("CMD_CREATE_NOTICE",CreateNoticeCmd);
         facade.registerCommand("CMD_CREATE_MAZE",CreateMazeCmd);
         facade.registerCommand("CMD_CREATE_MAZE_TWO",CreateMazeTwoCmd);
         facade.registerCommand("CMD_CREATE_TENWATER",CreateTenWaterCmd);
         facade.registerCommand("CMD_CREATE_SMALLHELP",CreateSmallHelpCmd);
         facade.registerCommand("CMD_CREATE_NPCTALK",CreateNpcTalkCmd);
         facade.registerCommand("CMD_CREATE_LOGINGIFT",CreateLoginGiftCmd);
         facade.registerCommand("CMD_CREATE_WING",CreateWingCmd);
         facade.registerCommand("CMD_CREATE_MILLION",CreateMillionCmd);
         facade.registerCommand("OPEN_MODULE",OpenModuleCmd);
         facade.registerCommand("CMD_CREATE_MORE_MAN_BATTLE",CreateMoreManBattleCmd);
         facade.registerCommand("CMD_CREATE_WAREHOUSE",CreateWarehouseCmd);
         facade.registerCommand("CMD_CREATE_COLLECT",CreateCollectCmd);
         facade.registerCommand("CMD_CREATE_UNION_DECORATE",CreateUnionDecorateCmd);
         facade.registerCommand("CMD_CREATE_UNION_BOSS",CreateUnionBossCmd);
         facade.registerCommand("CMD_CREATE_PET_EQUIP",CreatePetEquipCmd);
         facade.registerCommand("CMD_CREATE_AREAN_RANK",CreateArenaRankCmd);
         facade.registerCommand("CMD_CREATE_ACHIEVE",CreateAchieveCmd);
         facade.registerCommand("CHECK_MODULE_NOTICE",CheckModuleNoticeCmd);
         facade.registerCommand("CMD_CREATE_TIME_BOAT",CreateTimeBoatCmd);
         facade.registerCommand("CMD_CREATE_PET_PK",CreatePetPkCmd);
         facade.registerCommand("CMD_CREATE_HARD_COPY",CreateHardCopyCmd);
         facade.registerCommand("CMD_CREATE_QUESTION",CreateQuestionCmd);
         facade.registerCommand("CMD_CREATE_GROUPFORUM",CreateGroupForumCmd);
         facade.registerCommand("CMD_CREATE_WHAC_A_MOLE",CreateWhacAMoleCmd);
         facade.registerCommand("CMD_CREATE_RECHARGE",CreateRechargeCmd);
         facade.registerCommand("CMD_CREATE_INTEGRAL_ACTIVITY",CreateIntegralActivityCmd);
         facade.registerCommand("CMD_CREATE_BLESS",CreateBlessCmd);
         facade.registerCommand("CMD_CREATE_FA_TRAN",CreateFashionTranCmd);
         facade.registerCommand("CMD_CREATE_PET_NPC_TRAIN",CreatePetTrainCmd);
         facade.registerCommand("CMD_TEACHER_STUDENT",CreateTeacherStudentCmd);
         facade.registerCommand("CMD_CREATE_CHAT_PRIVATE",CreateChatPrivateCmd);
         facade.registerCommand("CMD_CREATE_PERSON",CreatePersonCmd);
         facade.registerCommand("CMD_CREATE_STONE_JOIN_MELT",CreateStoneJoinMeltCmd);
         facade.registerCommand("CMD_CREATE_EVERYDAY_ACTIVE",CreateEveryDayActiveCmd);
         facade.registerCommand("CMD_CREATE_LOCK_CLOUD",CreateLockCloudCmd);
         facade.registerCommand("CMD_CREATE_YUANXIAO",CreateYuanXiaoCmd);
         facade.registerCommand("CMD_CREATE_THEME",CreateThemeFightCmd);
         facade.registerCommand("CMD_CREATE_MODULE",CreateModuleCmd);
         facade.registerCommand("CMD_CREATE_BODYSTRONG",CreateBodyStrongCmd);
         facade.registerCommand("CMD_CREATE_SWORD",CreateSwordCmd);
         facade.registerCommand("CMD_USE_ITEM",UseItemCmd);
         facade.registerCommand("CMD_ITEM_RESOLVE",ItemResolveCmd);
         facade.registerCommand("CMD_CREATE_SIGNIN",CreateSignInCmd);
         facade.registerCommand("CMD_CREATE_UN_REDPACKET",CreateUnionRedpacketCmd);
         facade.registerCommand("CMD_CREATE_SAILING",CreateSailingCmd);
         facade.registerCommand("CMD_CREATE_MIDAUTUMN",CreateMidAutumnCmd);
         facade.registerCommand("CMD_CREATE_NEW_YEAR_SIGN",CreateNewYearSignCmd);
         facade.registerCommand("CMD_CREATE_DRAGON_BOAT",CreateDragonBoatCmd);
         facade.registerCommand("CMD_REVIVE_PLAYER",RevivePlayerCmd);
         facade.registerCommand("CMD_DirectRevivePlayerCmd",DirectRevivePlayerCmd);
         facade.registerCommand("CMD_CHANGE_SKILL_KEYCODE",ChangeSkillKeySetCmd);
         facade.registerCommand(Const.CMD_GAME_QUALITY_CHANGE,GameQualityCmd);
         facade.registerCommand(Const.CMD_GAME_SOUND_CHANGE,GameSoundCmd);
         facade.registerCommand(Const.CMD_HORSE_UPGRADE,HorseUpgradeCmd);
         facade.registerCommand(Const.CMD_RECONNECT_SERVER,ReconnectServer);
         facade.registerCommand(Const.CMD_HANDLE_TASK,HandleTaskCmd);
         facade.registerCommand("CMD_EnterLeagueRoom",EnterLeagueRoomCmd);
         facade.registerCommand("CMD_RoleMove",PlayerMoveCmd);
         facade.registerCommand("cmdleaveLeagueRoom",LeaveLeagueRoomCmd);
         facade.registerCommand("CMD_CHANGE_SCENE",ChangeSceneCmd);
         facade.registerCommand("cmdClearAllMonster",ClearAllMonster);
         facade.registerCommand("cmdLandClick",ClickLandCmd);
         facade.registerCommand("cmdLandOperate",LandOperateCmd);
         facade.registerCommand("cmdLandSeed",LandSeedCmd);
         facade.registerCommand("cmdLandWater",LandWaterCmd);
         facade.registerCommand("cmdLandStorage",LandStorageCmd);
         facade.registerCommand("cmdLandLock",LandLockCmd);
         facade.registerCommand("cmdTeamOperate",TeamOperateCmd);
         facade.registerCommand("cmdCreateTeam",CreateTeamCmd);
         facade.registerCommand("cmdCreateTeamOk",CreateTeamOkCmd);
         facade.registerCommand("cmdShowTeam",ShowTeamCmd);
         facade.registerCommand("cmdLoginServerTeam",TeamLoginServerCmd);
         facade.registerCommand("teamCmdCreate",TeamCreateCmd);
         facade.registerCommand("qcTeamOnReceive",TeamReceiveServerFrame);
         facade.registerCommand("cmdStartqc",QCStartCmd);
         facade.registerCommand("cmdLoginServerqc",QCLoginServerCmd);
         facade.registerCommand("qcCmdCreate",QCCreateCmd);
         facade.registerCommand("qcOnReceive",QCOnServerFrame);
         facade.registerCommand("qcSendKey",QCSendKey);
         facade.registerCommand("qcCmdBattleExit",QCBattleExitCmd);
         facade.registerCommand("qcCmdInvitePlayer",QCInvitePlayerCmd);
         facade.registerCommand("qcOnInvite",QCOnInviteCmd);
         facade.registerCommand("qcAnswerinvite",QCAnswerInviteCmd);
         facade.registerCommand("cmdMutilplayerOperation",MutilPlayerMapOperationCmd);
         facade.registerCommand("cmdMutilplayerInvite",MutilPlayerMapInvitePkCmd);
         facade.registerCommand("cmdRecordException",RecordExceptionCmd);
         facade.registerCommand("CMD_PK_BOSS_DAMAGE",PKBossSendDamageCmd);
         facade.registerCommand("cmdCreatePkBoss",CreateLeagueBossCmd);
         facade.registerCommand("CMD_LEAGUE_BOSS_HANDER",LeagueBossHander);
         facade.registerCommand("cmdChnageProfession",ChangeProfessionCmd);
         facade.registerCommand("onUseItem",OnUseItemCmd);
         facade.registerCommand("playAnimation",PlayAnimationCmd);
         facade.registerCommand("CMD_FAST_BUY_ITEM",FastBuyItemCmd);
         facade.registerCommand("cmdUseSummonItem",UseSummonItemCmd);
         facade.registerCommand("CMD_SELL_MORE_ITEM",SellItemMoreCmd);
         facade.registerCommand("CMD_START_REQUEST_DATA",StartRequestDataCmd);
         facade.registerCommand("CMD_CLEAR_DATA",ClearDataCmd);
         facade.registerCommand("CMD_CREATE_GM",CreateGmCmd);
         facade.registerCommand("CMD_TEAM_HORSE",TeamHorseCmd);
         // Give AIR time to process window messages between synchronous groups.
         var onReady:Function = param1.getBody() as Function;
         setTimeout(registerSkillConfig,STARTUP_PAUSE_MS,onReady,getTimer());
      }

      private function registerSkillConfig(onReady:Function, started:int) : void
      {
         facade.registerProxy(new SkillProxy());
         trace("initgame  SkillProxy=",getTimer() - started);
         facade.registerProxy(new FightAttributeProxy());
         trace("initgame  FightAttributeProxy=",getTimer() - started);
         setTimeout(registerWorldConfig,STARTUP_PAUSE_MS,onReady,started);
      }

      private function registerWorldConfig(onReady:Function, started:int) : void
      {
         facade.registerProxy(new ResourceProxy());
         trace("initgame  ResourceProxy=",getTimer() - started);
         facade.registerProxy(new LevelConfigProxy());
         trace("initgame  LevelConfigProxy=",getTimer() - started);
         facade.registerProxy(new RoleProxy());
         trace("initgame  RoleProxy=",getTimer() - started);
         facade.registerProxy(new MonsterProxy());
         trace("initgame  MonsterProxy=",getTimer() - started);
         setTimeout(registerBattleConfig,STARTUP_PAUSE_MS,onReady,started);
      }

      private function registerBattleConfig(onReady:Function, started:int) : void
      {
         facade.registerProxy(new DungeonItemProxy());
         trace("initgame  DungeonItemProxy=",getTimer() - started);
         facade.registerProxy(new BuffProxy());
         trace("initgame  BuffProxy=",getTimer() - started);
         facade.registerProxy(new CommonProxy());
         trace("initgame  CommonProxy=",getTimer() - started);
         setTimeout(registerItemConfig,STARTUP_PAUSE_MS,onReady,started);
      }

      private function registerItemConfig(onReady:Function, started:int) : void
      {
         facade.registerProxy(new ItemProxy());
         trace("initgame  ItemProxy",getTimer() - started);
         setTimeout(completeInitialization,STARTUP_PAUSE_MS,onReady,started);
      }

      private function completeInitialization(onReady:Function, started:int) : void
      {

         facade.registerProxy(new MAIProxy());
         facade.registerProxy(new DungeonRoleProxy());
         facade.registerProxy(new UnionListProxy());
         facade.registerProxy(new ChatPrivateProxy());
         facade.registerProxy(new ModuleInitDataProxy());
         facade.registerMediator(new EffectMediator("CMD_CREATE_EFFECT"));
         facade.registerProxy(new FashionEffectsProxy());
         facade.registerProxy(new SummerSurfingProxy());
         trace("initgame end=",getTimer() - started);
         if(false && GameData.uid == 100)
         {
            new CheckAsset();
         }
         if(onReady != null)
         {
            onReady();
         }
      }
   }
}

