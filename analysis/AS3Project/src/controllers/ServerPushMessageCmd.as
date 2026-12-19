package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.ywxgame.models.manager.RechargeManager;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.ActivityTaskManager;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.RecordNewManager;
   import models.managers.TeamModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import modules.chatPrivate.mvc.model.ChatPrivateProxy;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.moduleNotice.utils.MNConst;
   import modules.task.model.TaskModelManager;
   import modules.union.model.UnionListProxy;
   import modules.union.model.UnionModelManager;
   import modules.unionDecorate.model.UnionDecModelManager;
   import modules.unionRedpacket.model.UnRedModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ServerPushMessageCmd extends SimpleCommand
   {
      
      public function ServerPushMessageCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc18_:Array = null;
         var _loc13_:int = 0;
         var _loc9_:String = null;
         var _loc6_:String = null;
         var _loc2_:Number = NaN;
         var _loc7_:int = 0;
         var _loc17_:LevelConfigVO = null;
         var _loc15_:Number = NaN;
         var _loc14_:int = 0;
         var _loc4_:UnionListProxy = null;
         var _loc12_:ChatPrivateProxy = null;
         var _loc16_:Object = null;
         var _loc3_:Object = null;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         _loc16_ = null;
         "cmdServerPushMessage";
         super.execute(param1);
         var _loc11_:Object = param1.getBody();
         if(_loc11_.type == "onBroadcast")
         {
            if(_loc11_.message.version)
            {
               if(_loc11_.message.version != Unify.version)
               {
                  CreateComponent.createAutoWarnBar(_loc11_.message.msg);
               }
               return;
            }
            _loc18_ = _loc11_.message.msg.split("*");
            _loc13_ = 3;
            _loc9_ = _loc18_[0];
            if(_loc18_.length > 1)
            {
               _loc13_ = int(_loc18_[1]);
            }
            CreateComponent.createAutoWarnBar(_loc9_,_loc13_);
         }
         else if(_loc11_.type == "kicked")
         {
            if(_loc11_.message && _loc11_.message.reason && _loc11_.message.reason != "kick")
            {
               CreateComponent.createAutoWarnBar(_loc11_.message.reason,-1);
            }
            else
            {
               CreateComponent.createAutoWarnBar("",-1,1);
            }
         }
         else if(_loc11_.type == "onUpdateTaskData")
         {
            UserModelManager.getIns().getCurretPlayerInfo().taskListVo.update(_loc11_.message);
            Unify.log("onUpdateTaskData",_loc11_.message);
         }
         else if(_loc11_.type == "onTaskCompleted")
         {
            UserModelManager.getIns().getCurretPlayerInfo().taskListVo.complete(_loc11_.message.taskId);
            facade.sendNotification(Const.ADD_BUTTON_LIGHT,"task");
         }
         else if(_loc11_.type == "onChat")
         {
            if(String(_loc11_.message.content).substr(0,3) == "*#*")
            {
               _loc6_ = String(_loc11_.message.content).substr(3);
               CreateComponent.createAutoWarnBar(_loc6_);
            }
            else
            {
               facade.sendNotification(Const.PUSH_CHAT,_loc11_.message);
            }
         }
         else if(_loc11_.type == "onApplyJoinLeague")
         {
            trace(_loc11_);
         }
         else if(_loc11_.type == "onJoinLeague")
         {
            trace(_loc11_);
            UnionModelManager.getIns().unionId = _loc11_.message.leagueId;
            CreateComponent.createAutoWarnBar("你已经通过联盟申请");
            facade.sendNotification(Const.I_HAVE_UNION);
         }
         else if(_loc11_.type == "onLeaveLeague")
         {
            UnionModelManager.getIns().unionId = "NONE";
            UnionModelManager.getIns().setUnionData(null);
            if(_loc11_.message.oldLeaguePost)
            {
               UserModelManager.getIns().getCurretPlayerInfo().oldLeaguePost = _loc11_.message.oldLeaguePost;
            }
            if(_loc11_.message.resaon == "kicked")
            {
               CreateComponent.createAutoWarnBar("你已经被踢出联盟");
            }
            else
            {
               CreateComponent.createAutoWarnBar("你已经退出联盟");
            }
            facade.sendNotification(Const.I_NO_UNION);
         }
         else if(_loc11_.type == "onChangeViceLeader")
         {
            _loc2_ = Number(_loc11_.message.viceLeaderId);
            if(_loc2_ == GameData.uid)
            {
               if(_loc11_.message.oldLeaguePost)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().oldLeaguePost = _loc11_.message.oldLeaguePost;
               }
               UnionModelManager.getIns().unionPost = _loc11_.message.post;
               if(_loc11_.message.post == 1)
               {
                  CreateComponent.createAutoWarnBar("恭喜你获得副盟主职位");
               }
               else if(_loc11_.message.post == 3)
               {
                  CreateComponent.createAutoWarnBar("恭喜你获得护法职位");
               }
               else if(_loc11_.message.post == 4)
               {
                  CreateComponent.createAutoWarnBar("恭喜你获得精英职位");
               }
               else
               {
                  CreateComponent.createAutoWarnBar("你的职位已经被撤销");
               }
            }
         }
         else if(_loc11_.type == "onRecharge")
         {
            if(_loc11_.message.hasOwnProperty("additionalGem"))
            {
               CreateComponent.createAutoWarnBar("充值成功!返利" + _loc11_.message.curAdditionalGem,6);
               UserModelManager.getIns().getCurretPlayerInfo().additionalGem = _loc11_.message.additionalGem;
               UserModelManager.getIns().getCurretPlayerInfo().pointTicket = UserModelManager.getIns().getCurretPlayerInfo().pointTicket + _loc11_.message.curAdditionalGem;
            }
            else
            {
               CreateComponent.createAutoWarnBar("充值成功!",6);
            }
            if(_loc11_.message.hasOwnProperty("rechargeAdd"))
            {
               RecordNewManager.getIns().rechargeAdd = _loc11_.message.rechargeAdd;
               RechargeManager.getIns().selectReward = _loc11_.message.rechargeAdd;
            }
            _loc7_ = int(_loc11_.message.rechargeGem);
            UserModelManager.getIns().getCurretPlayerInfo().pointTicket = UserModelManager.getIns().getCurretPlayerInfo().pointTicket + _loc7_;
            facade.sendNotification("NF_UPDATE_POINT_TICKET",_loc7_);
            UserModelManager.getIns().getCurretPlayerInfo().rechargeOrder = CommonConfig.rechargeOrder;
            facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         }
         else if(_loc11_.type == "onVipLevelUp")
         {
            UserModelManager.getIns().getCurretPlayerInfo().vipLevel = _loc11_.message.vipLevle;
            UserModelManager.getIns().getCurretPlayerInfo().vipExp = _loc11_.message.vipExp;
            VipModelManager.getIns().setVipData(_loc11_.message.vipLevle,_loc11_.message.vipExp);
            facade.sendNotification("NF_UPDATE_SHOUCHONG_BTN");
         }
         else if(_loc11_.type == "onDecorate")
         {
            UnionDecModelManager.getIns().updateDecorationList(_loc11_.message);
         }
         else if(_loc11_.type == "onBuyDecorate")
         {
            UnionDecModelManager.getIns().replaceStartDeList(_loc11_.message.singleDeList);
            facade.sendNotification("NF_UNION_BUY_DECORATE",_loc11_.message);
         }
         else if(_loc11_.type == "onAddRedPacket")
         {
            _loc17_ = BattleModelManager.getIns().levelInfo;
            UnRedModelManager.getIns().redPacketList.push(_loc11_.message);
            facade.sendNotification("NF_UNION_REN_UPDATE",_loc11_.message,"true");
         }
         else if(_loc11_.type == "onGetRedPacket")
         {
            UnRedModelManager.getIns().updateRedPacket(_loc11_.message);
            facade.sendNotification("NF_UNION_REN_UPDATE",_loc11_.message);
         }
         else if(_loc11_.type == "onSendRecord")
         {
            RecordNewManager.getIns().setData(_loc11_.message);
         }
         else if(_loc11_.type == "onUpdateDungeonActivityCnt")
         {
            RecordNewManager.getIns().setDungeonActivityCnt(_loc11_.message.dungeonActivityCnt);
         }
         else if(_loc11_.type == "onSendStatus")
         {
            if(_loc11_.message.hasOwnProperty("passwordExpiredTime"))
            {
               _loc15_ = Number(_loc11_.message.passwordExpiredTime);
               UserModelManager.getIns().getRootPlayInfo().passwordExpiredTime = _loc15_;
               if(_loc15_ > 0)
               {
                  facade.sendNotification("CMD_SECOND_PASSWORD",null,"reset");
               }
            }
            for(var _loc10_:String in _loc11_.message.status)
            {
               _loc14_ = int(_loc10_);
               UserModelManager.getIns().getRecord()[_loc14_].status.endTime = _loc11_.message.status[_loc10_].endTime;
            }
         }
         else if(_loc11_.type == "onLeagueListProgress")
         {
            _loc4_ = facade.retrieveProxy("UnionListProxy") as UnionListProxy;
            _loc4_.push(_loc11_.message);
         }
         else if(_loc11_.type == "onFriendChat")
         {
            _loc12_ = facade.retrieveProxy("ChatPrivateProxy") as ChatPrivateProxy;
            _loc12_.push(_loc11_.message);
            facade.sendNotification(Const.PUSH_CHAT_PRIVATE,_loc11_.message);
         }
         else if(_loc11_.type == "onApprenticeResult")
         {
            CreateComponent.createAutoWarnBar(_loc11_.message.content);
            facade.sendNotification(Const.UPDATE_TEACHER_STUDENT);
         }
         else if(_loc11_.type == "onFriendRemove")
         {
            CreateComponent.createAutoWarnBar(_loc11_.message.content);
            facade.sendNotification(Const.UPDATE_TEACHER_STUDENT);
         }
         else if(_loc11_.type == "onUpdateLiveness")
         {
            RecordNewManager.getIns().setLiveness(_loc11_.message);
         }
         else if(_loc11_.type == "onDailyTaskUpdate")
         {
            DailyTaskManager.getIns().initTaskData(_loc11_.message);
         }
         else if(_loc11_.type == "onActivityTaskUpdate")
         {
            ActivityTaskManager.getIns().updateData(_loc11_.message);
            Unify.log("onActivityTaskUpdate",_loc11_.message);
            facade.sendNotification("UPDATE_LIGHT_BY_NAME","fishing");
            facade.sendNotification("UPDATE_LIGHT_BY_NAME","tiShenTuJian");
         }
         else if(_loc11_.type == "onMNTaskCompleted")
         {
            TaskModelManager.getIns().updateModuleNotice(_loc11_.message);
            facade.sendNotification(MNConst.UPDATE_MAIN,_loc11_.message);
         }
         else if(_loc11_.type == "onNewMail")
         {
            facade.sendNotification("CMD_START_REQUEST_DATA",["mail"]);
            CreateComponent.createAutoWarnBar("你有新邮件");
         }
         else if(_loc11_.type == "onRechargeActivityUpdate")
         {
            RechargeManager.getIns().rechargeActivity = _loc11_.message;
            facade.sendNotification("UPDATE_RECHARGE_ACTIVITY",_loc11_.message);
         }
         else if(_loc11_.type == "onRechargeActivityGemUpdate")
         {
            RechargeManager.getIns().activityRechargeGem = _loc11_.message;
            facade.sendNotification("UPDATE_RECHARGE_ACTIVITY",_loc11_.message);
         }
         else if(_loc11_.type == "onOpenYiPan")
         {
            RecordNewManager.getIns().openYiPan = true;
            facade.sendNotification("onOpenYiPan");
         }
         else if(_loc11_.type == "onPlayerJoinWaitingRoom")
         {
            _loc16_ = TeamModelManager.getIns().onPlayerJoinRoom(_loc11_.message.room);
            facade.sendNotification("onPlayerJoinWaitingRoom",_loc16_);
         }
         else if(_loc11_.type == "onPlayerLeaveWaitingRoom")
         {
            SimpleTextLog.getIns().log(SimpleTextLog.getIns().log(_loc11_.type));
            _loc16_ = TeamModelManager.getIns().onPlayerLeaveWaitingRoom(_loc11_.message.room);
            facade.sendNotification("onPlayerLeaveWaitingRoom",_loc16_);
            if(_loc11_.message.exitPlayerId == UserModelManager.getIns().playerUserVo1.userId)
            {
               facade.removeMediator("TeamViewMediator");
            }
         }
         else if(_loc11_.type == "onCreateMultiPlayerCopy")
         {
            facade.sendNotification("cmdLoginServerTeam",_loc11_);
         }
         else if(_loc11_.type == "onTeamCopyDrop")
         {
            if(!BattleModelManager.getIns().levelInfo)
            {
               BattleModelManager.getIns().levelInfo = LevelModelManager.getIns().getLevelByID(_loc11_.message.drops.id);
            }
            BattleModelManager.getIns().levelInfo.copyId = _loc11_.message.drops.copyId;
            BattleModelManager.getIns().buildDrops(_loc11_.message.drops);
         }
         else if(_loc11_.type == "onEnterTeamCopy")
         {
            if(_loc11_.message.code == 500)
            {
               facade.sendNotification("CMD_CODE_ERROR",_loc11_.message.error);
               facade.sendNotification("cmdGoToTown");
               facade.removeMediator("ShowTeamViewMediator");
               facade.removeMediator("TeamViewMediator");
            }
            else if(_loc11_.message.code == 200)
            {
               _loc3_ = _loc11_.message.cost;
               if(_loc3_.gem || _loc3_.gem == 0)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().pointTicket = _loc3_.gem;
               }
               _loc5_ = -1;
               if(_loc3_.hasOwnProperty("count"))
               {
                  _loc5_ = int(_loc3_.count);
               }
               if(_loc3_.hasOwnProperty("itemId") && _loc3_.hasOwnProperty("count"))
               {
                  _loc8_ = int(_loc3_.itemId);
                  UserModelManager.getIns().getCurretPlayerInfo().removeBagItemById(_loc8_,_loc5_);
               }
               else if(_loc3_.hasOwnProperty("itemId") == false && _loc3_.hasOwnProperty("count"))
               {
                  UserModelManager.getIns().getCurretPlayerInfo().collectPower = _loc5_;
               }
            }
         }
         else if(_loc11_.type == "onPlayerKickOutWaitingRoom")
         {
            _loc16_ = TeamModelManager.getIns().onPlayerKickOutWaitingRoom(_loc11_.message);
            facade.sendNotification("onPlayerKickOutWaitingRoom",_loc16_);
         }
         else if(_loc11_.type == "onPingWaitingRoom")
         {
            facade.sendNotification("onPingWaitingRoom",_loc11_.message);
         }
      }
   }
}

