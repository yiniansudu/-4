package controllers.battle.teams
{
   import com.game.engine.utils.SimpleTextLog;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.TeamModelManager;
   import models.managers.UserModelManager;
   import models.net.SocketTeamProxy;
   import models.vo.RequestVO;
   import models.vo.TeamVO;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamOperateCmd extends SimpleCommand
   {
      
      public static const onPlayerJoinWaitingRoom:String = "onPlayerJoinWaitingRoom";
      
      public static const onPlayerLeaveWaitingRoom:String = "onPlayerLeaveWaitingRoom";
      
      public static const onCreateMultiPlayerCopy:String = "onCreateMultiPlayerCopy";
      
      public static const onTeamCopyDrop:String = "onTeamCopyDrop";
      
      public static const onEnterTeamCopy:String = "onEnterTeamCopy";
      
      public static const onPlayerKickOutWaitingRoom:String = "onPlayerKickOutWaitingRoom";
      
      public static const onPingWaitingRoom:String = "onPingWaitingRoom";
      
      public static const LIST:int = 0;
      
      public static const CREATE:int = 1;
      
      public static const JOIN:int = 2;
      
      public static const EXIT:int = 3;
      
      public static const ENTER_BATTLE:int = 4;
      
      public static const GET_SERVRE_TIME:int = 5;
      
      public static const KICK:int = 6;
      
      public static const PING:int = 10;
      
      public static const broadcastMessagePingTime:int = 11;
      
      private var requ:RequestVO;
      
      private var op:int;
      
      private var callBack:Function;
      
      public function TeamOperateCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc2_:LevelConfigVO = null;
         op = param1.getBody().op;
         callBack = param1.getBody().back;
         var _loc3_:Object = null;
         switch(op)
         {
            case 0:
               _loc4_ = "scene.copyHandler.getMultiPlayerCopyWaitingRoom";
               break;
            case 1:
               _loc4_ = "scene.copyHandler.createMultiPlayerCopyWaitingRoom";
               _loc3_ = {};
               _loc3_.dungeonId = param1.getBody().dungeonId;
               break;
            case 2:
               _loc3_ = {};
               _loc3_.roomId = param1.getBody().roomId;
               _loc4_ = "scene.copyHandler.joinMultiPlayerCopyWaitingRoom";
               break;
            case 3:
               _loc3_ = {};
               _loc3_.roomId = param1.getBody().roomId;
               _loc4_ = "scene.copyHandler.exitMultiPlayerCopyWaitingRoom";
               break;
            case 4:
               _loc3_ = {};
               _loc3_.roomId = param1.getBody().roomId;
               _loc3_.dungeonId = param1.getBody().dungeonId;
               _loc4_ = "scene.copyHandler.createMultiPlayerCopy";
               _loc5_ = int(param1.getBody().dungeonId);
               _loc2_ = LevelModelManager.getIns().getLevelByID(_loc5_);
               BattleModelManager.getIns().levelInfo = _loc2_;
               break;
            case 6:
               _loc3_ = {};
               _loc3_.roomId = param1.getBody().roomId;
               _loc3_.targetPlayerId = param1.getBody().targetPlayerId;
               _loc4_ = "scene.copyHandler.kickMultiPlayerCopyWaitingRoom";
               break;
            case 10:
               _loc3_ = {};
               _loc3_.localTime = new Date().time;
               _loc3_.code = 200;
               _loc3_.roomId = param1.getBody().roomId;
               _loc4_ = "scene.copyHandler.ping";
               break;
            case 11:
               _loc3_ = param1.getBody().param;
               _loc4_ = "scene.copyHandler.broadcastMessagePingTime";
               break;
            case 5:
               _loc4_ = "copy.copyHandler.getServerTime";
               _loc3_ = {};
               _loc3_.callBack = callBack;
               requ = new RequestVO(_loc4_,_loc3_);
               requ.callBackFunc = callBack;
               getProxy().request(requ.route,requ.param,handReceiveOnRequest);
               return;
         }
         requ = new RequestVO(_loc4_,_loc3_,onCallBack);
         facade.sendNotification("cmdRequestServer",requ);
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         var _loc3_:String = "";
         for(var _loc2_:String in param1)
         {
            _loc3_ += _loc2_ + "-" + param1[_loc2_];
         }
         if(param1.code != 200)
         {
            SimpleTextLog.getIns().log(param1.error);
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         else if(op == 5)
         {
            BattleModelManager.getIns().teamEnterTime = param1.serverTime;
            if(requ.callBackFunc != null)
            {
               requ.callBackFunc.call(null,param1);
            }
         }
      }
      
      private function getProxy() : SocketTeamProxy
      {
         return facade.retrieveProxy("teamLoginSocketProxy") as SocketTeamProxy;
      }
      
      private function onCallBack(param1:Object) : void
      {
         var _loc4_:TeamVO = null;
         var _loc2_:TeamVO = null;
         var _loc3_:Object = null;
         if(param1.error)
         {
            facade.sendNotification("CMD_CODE_ERROR",param1.error);
         }
         if(param1.code == 200)
         {
            if(op == 0)
            {
               TeamModelManager.getIns().initTeamList(param1.rooms);
            }
            else if(op == 1)
            {
               if(param1.room.dungeonId == 0)
               {
                  param1.room.dungeonId = 8001;
               }
               _loc4_ = TeamModelManager.getIns().addTeam(param1.room);
               facade.sendNotification("cmdCreateTeamOk",{"team":_loc4_});
            }
            else if(op == 2)
            {
               if(param1.room.dungeonId == 0)
               {
                  param1.room.dungeonId = 8001;
               }
               _loc2_ = TeamModelManager.getIns().onJoin(param1.room);
               facade.sendNotification("cmdCreateTeamOk",{"team":_loc2_});
            }
            else if(op == 4)
            {
               trace("进入");
            }
            else if(op == 5)
            {
               BattleModelManager.getIns().teamEnterTime;
            }
            else if(op == 6)
            {
               BattleModelManager.getIns().teamEnterTime;
            }
            else if(op == 10)
            {
               _loc3_ = {};
               _loc3_.time = new Date().time - param1.localTime;
               _loc3_.roomId = param1.roomId;
               _loc3_.playerId = UserModelManager.getIns().playerUserVo1.userId;
               _loc3_.code = 200;
               sendNotification("cmdTeamOperate",{
                  "op":11,
                  "param":_loc3_
               });
            }
            if(callBack != null)
            {
               callBack.call();
            }
         }
      }
   }
}

