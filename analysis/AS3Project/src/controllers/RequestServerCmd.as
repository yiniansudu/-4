package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import flash.utils.setTimeout;
   import models.configs.CommonConfig;
   import models.managers.BattleModelManager;
   import models.net.LoginSocketProxy;
   import models.vo.RequestVO;
   import modules.utils.CreateComponent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import utils.WaitLayer;
   
   public class RequestServerCmd extends SimpleCommand
   {
      
      private var requestvo:RequestVO;
      
      public function RequestServerCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         requestvo = param1.getBody() as RequestVO;
         if(!requestvo)
         {
            throw new Error("err请求数据");
         }
         if(getProxy() && getProxy().connected)
         {
            if(!(requestvo.route == "room.awaitHandler.broadcastMessagePingTime" || requestvo.route == "room.awaitHandler.ping" || requestvo.route == "room.awaitHandler.broadcast" || requestvo.route == "scene.teamHandler.attackTeamHorseBoss"))
            {
               SimpleTextLog.getIns().log("发出协议:" + requestvo.route,JSON.stringify(requestvo.param));
            }
            if(requestvo.loading)
            {
               WaitLayer.Show();
            }
            getProxy().request(requestvo.route,requestvo.param,handReceiveOnRequest);
            facade.sendNotification("CMD_PROPLIST_COLLECT",requestvo.param,requestvo.route);
         }
         else
         {
            var settingsOwner:Object = requestvo.route == "scene.playerHandler.saveClientStore" ? LocalServerMethod.curSave : null;
            setTimeout(function():*
            {
               var response:Object;
               if(requestvo.route == "scene.playerHandler.saveClientStore" && requestvo.param.key == "SYS_SET")
               {
                  // Keep the keyed store expected by RecordNewManager. Never replace unrelated keys.
                  if(!settingsOwner || settingsOwner !== LocalServerMethod.curSave) return;
                  if(!settingsOwner.clientStore) settingsOwner.clientStore = {};
                  settingsOwner.clientStore.SYS_SET = requestvo.param.value;
                  response = {code:200};
               }
               else if(requestvo.route.indexOf("scene.equipSecondHandler.") == 0)
               {
                  response = OfflineFeathers.handle(requestvo.route.split(".").pop(),requestvo.param);
               }
               else if(requestvo.route == "scene.playerSecondHandler.getWareHouseInfo")
               {
                  response = OfflineWarehouse.open();
               }
               else if(requestvo.route == "scene.playerSecondHandler.operateWareHourse")
               {
                  response = OfflineWarehouse.transfer(requestvo.param);
               }
               else if((requestvo.route == "scene.playerHandler.learnSkill" ||
                  requestvo.route == "scene.playerHandler.upgradeSkill") && requestvo.passiveLevel >= 0)
               {
                  response = OfflinePassive.applyLevel(requestvo.param,requestvo.route == "scene.playerHandler.learnSkill",requestvo.passiveLevel);
               }
               else if(requestvo.route == "scene.copyHandler.collectData" ||
                  requestvo.route == "scene.copyHandler.endCollectData" || requestvo.route == "scene.playerSecondHandler.addCollectPower")
               {
                  response = OfflineCollect.handle(requestvo.route,requestvo.param);
               }
               else if(requestvo.route == "scene.playerFourthHandler.beginComposeSeed" ||
                  requestvo.route == "scene.playerFourthHandler.endComposeSeed")
               {
                  response = OfflineSeed.handle(requestvo.route,requestvo.param);
               }
               else if(OfflineSurvival.accepts(requestvo.route))
               {
                  response = OfflineSurvival.handle(requestvo.route.split(".").pop(),requestvo.param);
               }
               else if(requestvo.route.indexOf("scene.taskHandler.") == 0)
               {
                  response = OfflineWanted.handle(requestvo.route.split(".").pop(),requestvo.param);
               }
               else if(requestvo.route == "scene.itemHandler.generalShop")
               {
                  response = OfflineShop.buy(requestvo.param);
               }
               else if(requestvo.route == "scene.playerHandler.useItem1")
               {
                  response = LocalServerAnimalHandler.hatchRewardEgg(requestvo.param);
               }
               else if(requestvo.route == "scene.equipHandler.equip1")
               {
                  response = OfflineFashion.equip(requestvo.param);
               }
               else if(requestvo.route == "scene.equipHandler.isShowFashion")
               {
                  response = OfflineFashion.visibility(requestvo.param);
               }
               else if(requestvo.route == "scene.playerFourthHandler.petTrainReward")
               {
                  response = OfflinePetTraining.claim(requestvo.param);
               }
               if(response == null && requestvo.route == OfflineRechargeRewards.CLAIM_ROUTE)
               {
                  response = OfflineRechargeRewards.claim(requestvo.param);
               }
               else if(response == null)
               {
                  if(requestvo.route == "scene.playerHandler.enterScene") OfflinePassive.prepareLogin();
                  var petTicketBefore:int = OfflinePetTraining.ticketCountForCopy(requestvo);
                  response = LocalServerMethod.getReceive(requestvo);
                  if(petTicketBefore >= 0)
                  {
                     response = OfflinePetTraining.finishEntry(requestvo,response,petTicketBefore);
                  }
                  if(requestvo.route == "scene.playerHandler.enterScene" && response && response.code == 200)
                  {
                     OfflineFashion.recoverBag(response.curRecord);
                     OfflineShop.refreshWeek(response.curRecord);
                  }
                  if(requestvo.route == OfflineRechargeRewards.INFO_ROUTE && response && response.code == 200)
                  {
                     response.rechargeAdd = OfflineRechargeRewards.forDisplay(response.rechargeAdd);
                  }
               }
               OfflineFeathers.ensureIds(LocalServerMethod.curSave,requestvo.route == "scene.playerHandler.enterScene");
               handReceiveOnRequest(response);
               var AutosaveDataTune:int = int(LocalServerMethod.gameConfig.AutosaveDataTune.number);
               // 新建和读档的回调早于场景绑定，此时 curSave 可能为空或仍指向旧角色。
               // enterScene 会绑定并刷新当前角色，然后走下方原有的自动保存。
               if(AutosaveDataTune == 1 && requestvo.route != "connector.roleHandler.createRecord"
                  && requestvo.route != "connector.entryHandler.entry")
               {
                  LocalHold.saveDataAll();
               }
               facade.sendNotification("CMD_PROPLIST_COLLECT",requestvo.param,requestvo.route);
            },10);
         }
      }
      
      private function handReceiveOnRequest(param1:Object) : void
      {
         var _loc6_:String;
         var _loc3_:*;
         var _loc2_:*;
         var _loc5_:Array;
         var _loc4_:Array;
         var _loc9_:int;
         var _loc7_:Number;
         var _loc8_:int;
         var _loc10_:int;
         LocalHold.showMsg("联网接口返回: " + JSON.stringify(param1));
         _loc5_ = null;
         _loc4_ = null;
         _loc9_ = 0;
         _loc7_ = NaN;
         _loc8_ = 0;
         _loc10_ = 0;
         if(requestvo.loading)
         {
            WaitLayer.Remove();
         }
         _loc6_ = "";
         for(_loc3_ in param1)
         {
            _loc6_ += _loc3_ + "-" + param1[_loc3_];
         }
         try
         {
         }
         catch(error:Error)
         {
         }
         if(!(requestvo.route == "room.awaitHandler.broadcastMessagePingTime" || requestvo.route == "room.awaitHandler.ping" || requestvo.route == "room.awaitHandler.broadcast" || requestvo.route == "scene.teamHandler.attackTeamHorseBoss" || requestvo.route == "scene.playerThirdHandler.getAchievementInfo" || requestvo.route == "room.awaitHandler.getAwaitRoomList"))
         {
            SimpleTextLog.getIns().log("收到协议:" + requestvo.route + "  " + _loc6_);
         }
         if(param1.hasOwnProperty("code") == false)
         {
            throw new Error(requestvo.route + "----没有code");
         }
         if(param1.code != 200)
         {
            SimpleTextLog.getIns().log(param1.error);
            if(this.requestvo.noShowError == false)
            {
               facade.sendNotification("CMD_CODE_ERROR",param1.error);
            }
            if(requestvo.route == "scene.copyHandler.syncDropInfo1")
            {
               if(requestvo.callBackFunc != null)
               {
                  requestvo.callBackFunc.call(null,param1);
               }
            }
            else if(requestvo.route == "scene.copyHandler.createSinglePlayerCopy" || requestvo.route == "scene.leagueBossHandler.enterLeagueBossRoom")
            {
               if(requestvo.callBackFunc != null)
               {
                  requestvo.callBackFunc.call(null,param1);
               }
            }
            else if(requestvo.route == "scene.socialHandler.getUserShowFigure")
            {
               if(requestvo.callBackFunc != null)
               {
                  requestvo.callBackFunc.call(null,param1);
               }
            }
            requestvo.allwayCallBack && requestvo.allwayCallBack(param1);
            return;
         }
         _loc2_ = param1;
         switch(requestvo.route)
         {
            case "connector.entryHandler.entry":
               facade.sendNotification("cmdEnterScene");
               break;
            case "scene.playerHandler.enterScene":
               CreateComponent.closeAutoWarnBar();
               facade.sendNotification("cmdStartGame",param1);
               break;
            case "scene.copyHandler.createSinglePlayerCopy":
               trace("连接副本成功");
               _loc5_ = [];
               if(CommonConfig.dungeonActivityMonsterIDs)
               {
                  _loc5_ = CommonConfig.dungeonActivityMonsterIDs.split(";");
                  _loc4_ = [];
                  if(_loc5_.length > 0)
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc5_.length)
                     {
                        _loc7_ = Number(_loc5_[_loc9_]);
                        _loc8_ = 0;
                        if(param1.drops && param1.drops.config)
                        {
                           if(param1.drops.config[_loc7_])
                           {
                              _loc8_ = int(param1.drops.config[_loc7_].count);
                           }
                        }
                        SimpleTextLog.getIns().log("掉落中随机怪数量=" + _loc8_,"要随机的怪=" + _loc7_);
                        if(_loc8_ > 0)
                        {
                           _loc10_ = 0;
                           while(_loc10_ < _loc8_)
                           {
                              _loc4_.push(_loc7_);
                              _loc10_++;
                           }
                        }
                        _loc9_++;
                     }
                  }
               }
               facade.sendNotification("CMD_GO_IN_BATTLE",{"dungeonActivityMonsterIDs":_loc4_});
               BattleModelManager.getIns().levelInfo.copyId = param1.drops.copyId;
               BattleModelManager.getIns().buildDrops(param1.drops);
               CreateBattleCmd.CREATED = false;
               break;
            case "scene.animalHandler.catchHorse":
               trace("抓坐骑响应");
               facade.sendNotification("cmdCatchHorseComplete",param1);
         }
         if(requestvo.callBackFunc != null)
         {
            requestvo.callBackFunc.call(null,_loc2_);
         }
      }
      
      private function getProxy() : LoginSocketProxy
      {
         return facade.retrieveProxy("LoginSocketProxy") as LoginSocketProxy;
      }
   }
}

