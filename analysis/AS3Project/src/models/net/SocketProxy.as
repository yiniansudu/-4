package models.net
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import modules.utils.CreateComponent;
   import org.idream.pomelo.Pomelo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SocketProxy extends Proxy
   {
      
      private var _server:Pomelo;
      
      private var _connected:Boolean;
      
      protected var isKicked:Boolean = false;
      
      protected var ip:String;
      
      protected var port:int;
      
      protected var connectNum:int = 0;
      
      public function SocketProxy(param1:String, param2:String, param3:int)
      {
         super(param1,null);
         this.ip = param2;
         this.port = param3;
         reConnet();
      }
      
      public function get connected() : Boolean
      {
         return _connected;
      }
      
      protected function reConnet() : void
      {
         if(_server)
         {
            _server.removeEventListener("ioError",onIoError);
            _server.removeEventListener("securityError",onSecurityError);
            _server.removeEventListener("close",onClose);
            _server.destroy();
            _server.disconnect();
            _server = null;
         }
         _server = new Pomelo();
         _server.init(ip,port,null,onConnetResponse,GameData.protos);
         _server.addEventListener("ioError",onIoError);
         _server.addEventListener("securityError",onSecurityError);
         _server.addEventListener("close",onClose);
         _server.on("onBroadcast",onBroadcast);
         _server.on("kicked",onBroadcast);
         _server.on("onUpdateTaskData",onBroadcast);
         _server.on("onTaskCompleted",onBroadcast);
         _server.on("onChat",onBroadcast);
         _server.on("onApplyJoinLeague",onBroadcast);
         _server.on("onJoinLeague",onBroadcast);
         _server.on("onLeaveLeague",onBroadcast);
         _server.on("onChangeViceLeader",onBroadcast);
         _server.on("onRecharge",onBroadcast);
         _server.on("onVipLevelUp",onBroadcast);
         _server.on("onBuyDecorate",onBroadcast);
         _server.on("onMove",onMove);
         _server.on("onRoleEnterLeagueRoom2",onRoleEnter2);
         _server.on("onRoleLeveLeagueRoom",onRoleLeveLeagueRoom);
         _server.on("onDecorate",onChangeDecor);
         _server.on("onBossRankSort",onLegBossRank);
         _server.on("onLeagueBossOpen",onLeagueBossOpen);
         _server.on("onLeagueBossEnd",onLeagueBossEnd);
         _server.on("onEnterLeagueBossRoom",onEnterLeagueBossRoom);
         _server.on("onLeaveLeagueBossRoom",onLeaveLeagueBossRoom);
         _server.on("onJoinLeagueBossCopy",this.onLeagueBossHander);
         _server.on("onExitLeagueBossCopy",this.onLeagueBossHander);
         _server.on("onBossCopyKillRank",this.onLeagueBossHander);
         _server.on("onFinishLeagueBossCopy",this.onLeagueBossHander);
         _server.on("onLeagueBossHpChange",this.onLeagueBossHander);
         _server.on("onBossCopySelfHit",this.onLeagueBossHander);
         _server.on("onInvite",onInvite);
         _server.on("onCreateCopy",onPkonCreateCopy);
         _server.on("onAddRedPacket",onBroadcast);
         _server.on("onGetRedPacket",onBroadcast);
         _server.on("onSendRecord",onBroadcast);
         _server.on("onUpdateDungeonActivityCnt",onBroadcast);
         _server.on("onSendStatus",onBroadcast);
         _server.on("onLeagueListProgress",onBroadcast);
         _server.on("onFriendChat",onBroadcast);
         _server.on("onApprenticeResult",onBroadcast);
         _server.on("onFriendRemove",onBroadcast);
         _server.on("onUpdateLiveness",onBroadcast);
         _server.on("onDailyTaskUpdate",onBroadcast);
         _server.on("onActivityTaskUpdate",onBroadcast);
         _server.on("onMNTaskCompleted",onBroadcast);
         _server.on("onNewMail",onBroadcast);
         _server.on("onRechargeActivityUpdate",onBroadcast);
         _server.on("onRechargeActivityGemUpdate",onBroadcast);
         _server.on("onOpenYiPan",onBroadcast);
         _server.on("onPingWaitingRoom",onBroadcast);
         _server.on("onPlayerJoinWaitingRoom",onBroadcast);
         _server.on("onPlayerLeaveWaitingRoom",onBroadcast);
         _server.on("onCreateMultiPlayerCopy",onBroadcast);
         _server.on("onTeamCopyDrop",onBroadcast);
         _server.on("onEnterTeamCopy",onBroadcast);
         _server.on("onPlayerKickOutWaitingRoom",onBroadcast);
         _server.on("onUseLeagueItem",onUseLeagueItem);
         _server.on("onEnterMap",onMapBroadcast);
         _server.on("onExitMap",onMapBroadcast);
         _server.on("onMoveMap",onMapBroadcast);
         _server.on("onBroadcastMap",onMapBroadcast);
         _server.on("onRequestPK",onMapBroadcast);
         _server.on("onRequestPKResult",onMapBroadcast);
         _server.on("onPlayerJoinAwaitRoom",onTeamBroadcast);
         _server.on("onPlayerLeaveAwaitRoom",onTeamBroadcast);
         _server.on("onPlayerChangeStatus",onTeamBroadcast);
         _server.on("onPlayerChangeSeat",onTeamBroadcast);
         _server.on("onInviteJoinAwaitRoom",onTeamBroadcast);
         _server.on("onKickOutAwaitRoom",onTeamBroadcast);
         _server.on("onPingAwaitRoom",onTeamBroadcast);
         _server.on("onSendChat",onTeamBroadcast);
         _server.on("onLoadingProgress",onTeamBroadcast);
         _server.on("onTeamHorseDungeonChange",onTeamBroadcast);
         _server.on("onTeamHorseStart",onTeamBroadcast);
         _server.on("onTeamHorseDungeonFinish",onTeamBroadcast);
         _server.on("onTeamHorseFail",onTeamBroadcast);
         _server.on("onTeamHorseBossFail",onTeamBroadcast);
         _server.on("onTeamHorseBossBegin",onTeamBroadcast);
         _server.on("onTeamHorseBossHP",onTeamBroadcast);
         _server.on("onTeamHorseBossSuccess",onTeamBroadcast);
         _server.on("onTeamHorseTeamHp",onTeamBroadcast);
         _server.on("onPlayerDead",onTeamBroadcast);
      }
      
      protected function onClose(param1:Event) : void
      {
         trace(param1);
      }
      
      protected function onSecurityError(param1:SecurityErrorEvent) : void
      {
         SimpleTextLog.getIns().log("SECURITY_ERROR-安全错误");
         CreateComponent.createAutoWarnBar("连接服务器失败，请刷新游戏再进。",3,34,true);
         this.showTip();
      }
      
      protected function onIoError(param1:IOErrorEvent) : void
      {
         SimpleTextLog.getIns().log("连不上服务器");
         this.showTip();
      }
      
      private function showTip() : void
      {
         var _loc1_:Date = new Date();
         if(_loc1_.hours == 7 && _loc1_.minutes <= 30)
         {
            CreateComponent.createAutoWarnBar("服务器维护中，请10分钟后刷新登陆");
         }
         else
         {
            CreateComponent.createAutoWarnBar("服务器连接失败请刷新");
         }
      }
      
      private function onConnetResponse(param1:Object) : void
      {
         connectNum = 0;
         if(param1.code == 200)
         {
            _connected = true;
            onConnet(param1);
         }
         else
         {
            trace("connect failed:",param1.code);
         }
      }
      
      protected function onConnet(param1:Object) : void
      {
      }
      
      public function request(param1:String, param2:Object, param3:Function) : void
      {
         this._server.request(param1,param2,param3);
      }
      
      public function on(param1:String, param2:Function) : void
      {
         _server.on(param1,param2);
      }
      
      private function onBroadcast(param1:Object) : void
      {
         facade.sendNotification("cmdServerPushMessage",param1);
         if(param1.type == "kicked")
         {
            isKicked = true;
         }
      }
      
      private function onMapBroadcast(param1:Object) : void
      {
         facade.sendNotification("cmdMutilplayerOperation",param1,"server");
         facade.sendNotification("cmdMutilplayerInvite",param1,"server");
         if(param1.type == "kicked")
         {
            isKicked = true;
         }
      }
      
      private function onTeamBroadcast(param1:Object) : void
      {
         facade.sendNotification("CMD_TEAM_HORSE",param1);
         if(param1.type == "kicked")
         {
            isKicked = true;
         }
      }
      
      private function onMove(param1:Object) : void
      {
         facade.sendNotification("CMD_RoleMove",param1,"server");
      }
      
      private function onRoleEnter(param1:Object) : void
      {
         facade.sendNotification("CMD_EnterLeagueRoom",param1,"server");
      }
      
      private function onRoleEnter2(param1:Object) : void
      {
         facade.sendNotification("CMD_EnterLeagueRoom",param1,"server");
      }
      
      private function onRoleLeveLeagueRoom(param1:Object) : void
      {
         facade.sendNotification("cmdleaveLeagueRoom",param1,"server");
      }
      
      private function onChangeDecor(param1:Object) : void
      {
         var _loc3_:String = "add";
         if(param1.message.type == 2)
         {
            _loc3_ = "remove";
         }
         var _loc2_:int = int(param1.message.itemId);
         facade.sendNotification("cmdServerPushMessage",param1);
         facade.sendNotification("nfDecor",_loc2_,_loc3_);
      }
      
      private function onLegBossRank(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_RANK",param1);
      }
      
      private function onLeagueBossEnd(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_END",param1);
      }
      
      private function onLeagueBossOpen(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_OPEN",param1);
      }
      
      private function onEnterLeagueBossRoom(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_PLAYER_ENTER",param1);
      }
      
      private function onLeaveLeagueBossRoom(param1:Object) : void
      {
         facade.sendNotification("NF_LEG_BOSS_PLAYER_LEAVE",param1);
      }
      
      private function onLeagueBossHander(param1:Object) : void
      {
         facade.sendNotification("CMD_LEAGUE_BOSS_HANDER",param1);
      }
      
      private function onPkonCreateCopy(param1:Object) : void
      {
         if(BattleModelManager.getIns().levelInfo && BattleModelManager.getIns().levelInfo.isLeague())
         {
         }
         BattleModelManager.getIns().lasetLevel = BattleModelManager.getIns().levelInfo;
         facade.sendNotification("cmdLoginServerqc",param1);
      }
      
      private function onInvite(param1:Object) : void
      {
         facade.sendNotification("qcOnInvite",param1);
      }
      
      private function onUseLeagueItem(param1:Object) : void
      {
         var _loc2_:PropVo = null;
         var _loc3_:Object = param1.message;
         if(UserModelManager.getIns().getCurretPlayerInfo() && param1.message.uid != UserModelManager.getIns().getCurretPlayerInfo().userId)
         {
            _loc2_ = ItemVoManager.getIns().getPropVoById(_loc3_.itemId);
            if(_loc2_ && _loc2_.propType == 76)
            {
               return;
            }
            facade.sendNotification("onUseItem",_loc3_);
         }
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         facade.sendNotification("cmdLoginServer",param1);
      }
      
      override public function onRemove() : void
      {
         trace("onRemove=",this);
         super.onRemove();
         if(_server)
         {
            _server.removeEventListener("ioError",onIoError);
            _server.removeEventListener("securityError",onSecurityError);
            _server.removeEventListener("close",onClose);
            _server.destroy();
            _server.disconnect();
            _server = null;
         }
      }
      
      public function disconnect() : void
      {
         _server.disconnect();
         _server = null;
         _connected = false;
      }
   }
}

