package models.net
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.SecurityErrorEvent;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import modules.utils.CreateComponent;
   import org.idream.pomelo.Pomelo;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SocketTeamProxy extends Proxy
   {
      
      public static const NAME:String = "teamLoginSocketProxy";
      
      private var _server:Pomelo;
      
      private var _connected:Boolean;
      
      protected var isKicked:Boolean = false;
      
      protected var ip:String;
      
      protected var port:int;
      
      protected var connectNum:int = 0;
      
      private var message:Object;
      
      public function SocketTeamProxy(param1:String, param2:int, param3:Object)
      {
         super("teamLoginSocketProxy",null);
         this.ip = param1;
         this.port = param2;
         this.message = param3;
         reConnet();
      }
      
      public function get connected() : Boolean
      {
         return _connected;
      }
      
      protected function reConnet() : void
      {
         _server = new Pomelo();
         _server.init(ip,port,null,onConnetResponse);
         _server.addEventListener("ioError",onIoError);
         _server.addEventListener("securityError",onSecurityError);
         _server.addEventListener("close",onClose);
         _server.on("onAllLoadComplete",onAllLoadComplete);
         _server.on("onSendTeamFrame",onSendFrame);
      }
      
      protected function onClose(param1:Event) : void
      {
         SimpleTextLog.getIns().log("team服务器关闭");
         facade.removeProxy("teamLoginSocketProxy");
      }
      
      protected function onSecurityError(param1:SecurityErrorEvent) : void
      {
         SimpleTextLog.getIns().log("pkSECURITY_ERROR-安全错误");
         CreateComponent.createAutoWarnBar("连接服务器失败，请刷新游戏再进。",3,34,true);
      }
      
      protected function onIoError(param1:IOErrorEvent) : void
      {
         SimpleTextLog.getIns().log("连不上服务器");
      }
      
      private function onConnetResponse(param1:Object) : void
      {
         SimpleTextLog.getIns().log("连上服务器了");
         connectNum = 0;
         if(param1.code == 200)
         {
            _connected = true;
            onConnet(param1);
         }
         else
         {
            trace("pk connect failed:",param1.code);
         }
      }
      
      protected function onConnet(param1:Object) : void
      {
         request("copy.copyHandler.reEnter",{
            "instId":this.message.instId,
            "playerId":this.message.myId,
            "password":this.message.password
         },null);
         request("copy.copyHandler.enter",{
            "instId":this.message.instId,
            "playerId":this.message.myId,
            "password":this.message.password,
            "abnormalFrameNum":0
         },enterCallBack);
      }
      
      private function enterCallBack(param1:Object) : void
      {
         if(param1.code == 200)
         {
            BattleModelManager.getIns().initTeam(param1.info);
            facade.sendNotification("teamCmdCreate",this.message);
            return;
         }
         throw new Error("team错误");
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
         SimpleTextLog.getIns().log(this,"onBroadcast",param1.type);
         facade.sendNotification("cmdServerPushMessage",param1);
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
      
      private function onAllLoadComplete(param1:Object) : void
      {
         SimpleTextLog.getIns().log(UserModelManager.getIns().getCurretPlayerInfo().userId + "->onAllLoadComplete",new Date());
         BattleModelManager.getIns().teamStartTime = param1.message.startTime;
         facade.sendNotification("nfAllLoadComplete",param1);
      }
      
      private function onSendFrame(param1:Object) : void
      {
         facade.sendNotification("qcTeamOnReceive",param1);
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

