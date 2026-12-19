package controllers
{
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import flash.utils.setTimeout;
   import models.GameData;
   import models.configs.LevelConfigVO;
   import models.constants.Const;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.BuffSceneManager;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.horse.HorseListVo;
   import models.vo.players.BagVO;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.sailing.model.SailingModelManager;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SyncDropCmd extends UICommnd
   {
      
      public static var loadingMc:MovieClip;
      
      public static var LOADING:Boolean = false;
      
      public static var _list:Array = [];
      
      private var createModuleName:String;
      
      private var bid:int;
      
      private var callBack:Object;
      
      private var _pick:Object = {};
      
      private var completed:Boolean;
      
      private var gotoTown:Boolean = false;
      
      private var gotoMenu:Boolean = false;
      
      public function SyncDropCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(LOADING)
         {
            _list.push(param1);
            return;
         }
         var _loc3_:LevelConfigVO = BattleModelManager.getIns().levelInfo;
         var _loc9_:Boolean = false;
         if(param1.getBody() && param1.getBody().hasOwnProperty("must"))
         {
            _loc9_ = Boolean(param1.getBody().must);
         }
         if(param1.getBody() && param1.getBody().hasOwnProperty("gotoTown"))
         {
            gotoTown = true;
         }
         if(param1.getBody() && param1.getBody().hasOwnProperty("gotoMenu"))
         {
            gotoMenu = param1.getBody().gotoMenu;
         }
         if(BattleModelManager.getIns().baoxianTotal && _loc9_ == false)
         {
            SimpleTextLog.getIns().log("有遗留宝箱1");
            facade.sendNotification(Const.SYNC_DROP_COMPLETE,null,param1.getType());
            return;
         }
         if(BattleModelManager.getIns().baoxianTotal && _loc9_ == true)
         {
            SimpleTextLog.getIns().log("有遗留宝箱2");
            if(param1.getBody().hasOwnProperty("enterW"))
            {
               facade.sendNotification("PICK_UP_BATTLE_BOX",{
                  "box":BattleModelManager.getIns().baoxianTotal,
                  "enterW":true,
                  "body":param1.getBody()
               });
            }
            else
            {
               facade.sendNotification("PICK_UP_BATTLE_BOX",BattleModelManager.getIns().baoxianTotal);
            }
            return;
         }
         Const.CMD_SYNC_DROP;
         bid = 0;
         if(param1.getBody() && param1.getBody().hasOwnProperty("bid"))
         {
            completed = true;
            bid = param1.getBody().bid;
         }
         else if(param1.getBody() && param1.getBody().hasOwnProperty("res"))
         {
            completed = param1.getBody().res;
         }
         if(param1.getBody() && param1.getBody().hasOwnProperty("callBack"))
         {
            callBack = param1.getBody().callBack;
         }
         if(param1.getBody() && param1.getBody().hasOwnProperty("must"))
         {
            completed = param1.getBody().res;
            _loc9_ = Boolean(param1.getBody().must);
         }
         createModuleName = param1.getType();
         var _loc8_:Boolean = false;
         if(param1.getBody() && param1.getBody().hasOwnProperty("enterW") && param1.getBody().enterW == 1)
         {
            _loc8_ = true;
         }
         if(_loc3_ && _loc3_.clearType == 4)
         {
            completed = _loc8_;
         }
         var _loc6_:Object = BattleModelManager.getIns().getFinishCopyToServer(completed);
         if(!_loc6_ && BattleModelManager.getIns().isTeam)
         {
            facade.sendNotification(Const.SYNC_DROP_COMPLETE,null,createModuleName);
            return;
         }
         if(!_loc6_)
         {
            _loc6_ = {};
         }
         var _loc4_:int = int(_loc6_.completed);
         if(param1.getBody() && param1.getBody().hasOwnProperty("enterW") && param1.getBody().enterW == 1)
         {
            _loc6_.completed |= 16777216;
         }
         if(!_loc3_)
         {
            return;
         }
         if(_loc3_.isPK() || _loc3_.isLegBoss() || _loc3_.isPetPk())
         {
            _loc6_ = {
               "mobIds":[],
               "pickItems":[]
            };
         }
         else if(_loc3_.isSeaWar())
         {
            for(var _loc5_:String in _loc6_.pickItems)
            {
               _pick[_loc5_] = _loc6_.pickItems[_loc5_];
            }
         }
         if(_loc9_)
         {
            if(!_loc6_)
            {
               _loc6_ = {"mobIds":[]};
            }
         }
         else if(!_loc6_)
         {
            facade.sendNotification(Const.SYNC_DROP_COMPLETE,null,createModuleName);
            return;
         }
         if(_loc9_ == false && _loc6_.mobIds.length == 0 && _loc6_.pickItems.length == 0 && completed == false)
         {
            facade.sendNotification(Const.SYNC_DROP_COMPLETE,null,createModuleName);
            return;
         }
         var _loc2_:Class = AssetManager.getIns().getClass("ui","load_mc");
         if(_loc2_ != null)
         {
            if(!SyncDropCmd.loadingMc)
            {
               SyncDropCmd.loadingMc = new _loc2_();
               SyncDropCmd.loadingMc.cacheAsBitmap = true;
               SyncDropCmd.loadingMc.mouseEnabled = SyncDropCmd.loadingMc.mouseChildren = false;
            }
            if(SyncDropCmd.loadingMc)
            {
               addChild(SyncDropCmd.loadingMc);
               SyncDropCmd.loadingMc.x = 940 / 2;
               SyncDropCmd.loadingMc.y = 590 / 2;
            }
         }
         GameData.stage.mouseChildren = false;
         if(param1.getBody() && param1.getBody().hasOwnProperty("searWarComplete"))
         {
            completed = param1.getBody().searWarComplete;
         }
         LOADING = true;
         var _loc7_:RequestVO = new RequestVO("scene.copyHandler.syncDropInfo1",_loc6_);
         _loc7_.callBackFunc = this.onSendComplete;
         if(BattleModelManager.getIns().levelInfo.isLegBoss() == false)
         {
            facade.sendNotification("cmdRequestServer",_loc7_);
         }
         else
         {
            this.onSendComplete({});
         }
         setTimeout(check,5000);
      }
      
      private function check() : void
      {
         if(!(GameData.stage.mouseChildren || !SyncDropCmd.loadingMc.parent))
         {
            SimpleTextLog.getIns().logErr("服务器无响应!");
         }
      }
      
      private function onSendComplete(param1:Object) : void
      {
         var _loc5_:Object = null;
         var _loc8_:RequestVO = null;
         var _loc3_:BagVO = null;
         var _loc10_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc7_:HorseListVo = null;
         var _loc2_:UpdateVo = null;
         var _loc6_:ItemVo = null;
         var _loc9_:BagVO = null;
         _loc10_ = 0;
         _loc4_ = null;
         LOADING = false;
         if(SyncDropCmd.loadingMc)
         {
            if(SyncDropCmd.loadingMc.parent && SyncDropCmd.loadingMc.parent.contains(SyncDropCmd.loadingMc))
            {
               SyncDropCmd.loadingMc.parent.removeChild(SyncDropCmd.loadingMc);
            }
         }
         GameData.stage.mouseChildren = true;
         if(gotoMenu)
         {
            return;
         }
         if(BattleModelManager.getIns().levelInfo.isSeaWar())
         {
            _loc5_ = {"completed":(completed ? 1 : 0)};
            if(BattleModelManager.getIns().levelInfo.isCombineBossLevel())
            {
               _loc5_.sailingLayer = BattleModelManager.getIns().getCombine().ID;
               _loc5_.p1 = UserModelManager.getIns().getShip(1).pickEqu;
               _loc5_.p2 = UserModelManager.getIns().getShip(2).pickEqu;
               _loc5_.pickItems = _pick;
            }
            _loc8_ = new RequestVO("scene.playerSecondHandler.updateSailingInfo",_loc5_);
            _loc8_.callBackFunc = onSailUpdateComplete;
            facade.sendNotification("cmdRequestServer",_loc8_);
         }
         if(param1.code == 200)
         {
            BattleModelManager.getIns().clearPick();
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().equipsBag;
            if(param1.add == false)
            {
               openModule();
               return;
            }
            if(param1.add["newEquips"])
            {
               _loc10_ = 0;
               while(_loc10_ < param1.add.newEquips.length)
               {
                  _loc3_.removeNoEnteyItemById(param1.add.newEquips[_loc10_].id);
                  _loc4_ = new ItemVo();
                  _loc4_.buildFromObject(param1.add.newEquips[_loc10_]);
                  _loc3_.addItem(_loc4_);
                  _loc10_++;
               }
            }
            if(param1.add["horseInfo"])
            {
               _loc10_ = 0;
               while(_loc10_ < param1.add.horseInfo.length)
               {
                  _loc7_ = UserModelManager.getIns().getCurretPlayerInfo().horseListVo;
                  _loc7_.addHorseInfo(param1.add.horseInfo[_loc10_],"syncDrop");
                  facade.sendNotification("NF_REFRESH_PET_EXP",{
                     "type":"horse",
                     "entityId":param1.add.horseInfo[_loc10_].entityId,
                     "exp":param1.add.horseInfo[_loc10_].exp
                  });
                  _loc10_++;
               }
            }
            if(param1.add["petInfo"])
            {
               _loc10_ = 0;
               while(_loc10_ < param1.add.petInfo.length)
               {
                  _loc2_ = new UpdateVo();
                  _loc2_.data = param1.add.petInfo[_loc10_];
                  _loc2_.type = 3;
                  facade.sendNotification("CMD_UPDATE_PETLIST",_loc2_);
                  facade.sendNotification("NF_REFRESH_PET_EXP",{
                     "type":"pet",
                     "entityId":param1.add.petInfo[_loc10_].entityId,
                     "exp":param1.add.petInfo[_loc10_].exp
                  });
                  _loc10_++;
               }
            }
            if(param1.add["totalSpirit"])
            {
               UserModelManager.getIns().totalSpirit = param1.add["totalSpirit"];
            }
            if(param1.add["xinYuanBi"])
            {
               UserModelManager.getIns().getCurretPlayerInfo().xinYuanBi = param1.add["xinYuanBi"];
            }
            if(param1.add["beiKe"])
            {
               UserModelManager.getIns().getCurretPlayerInfo().beiKe = param1.add["beiKe"];
            }
            if(param1.add["buffs"])
            {
               BuffSceneManager.getIns().updateBattle(param1.add);
               BuffModelManager.getIns().advanceTime(33);
               if(gotoTown)
               {
                  BuffModelManager.getIns().clearAllBuff();
               }
            }
            if(param1.add["newFeatherInfo"])
            {
               _loc10_ = 0;
               while(_loc10_ < param1.add.newFeatherInfo.length)
               {
                  UserModelManager.getIns().getCurretPlayerInfo().featherBag.removeNoEnteyItemById(param1.add.newFeatherInfo[_loc10_].id);
                  _loc6_ = new ItemVo();
                  _loc6_.buildFromObject(param1.add.newFeatherInfo[_loc10_]);
                  UserModelManager.getIns().getCurretPlayerInfo().featherBag.addItem(_loc6_);
                  _loc10_++;
               }
            }
            if(param1.add["newSouls"])
            {
               _loc9_ = UserModelManager.getIns().getCurretPlayerInfo().soulBag;
               _loc10_ = 0;
               while(_loc10_ < param1.add.newSouls.length)
               {
                  _loc9_.removeNoEnteyItemById(param1.add.newSouls[_loc10_].id);
                  _loc4_ = new ItemVo();
                  _loc4_.buildFromObject(param1.add.newSouls[_loc10_]);
                  _loc9_.addItem(_loc4_);
                  _loc10_++;
               }
            }
         }
         if(callBack != null)
         {
            callBack.call();
         }
         if(UserModelManager.getIns().playerUserVo1)
         {
            if(UserModelManager.getIns().playerUserVo1.mode == 3)
            {
               facade.sendNotification("nfSkillMode",{
                  "user":UserModelManager.getIns().playerUserVo1,
                  "check":1
               });
               facade.sendNotification("nfItemMode",{
                  "user":UserModelManager.getIns().playerUserVo1,
                  "check":1
               });
            }
         }
         if(UserModelManager.getIns().playerUserVo2)
         {
            if(UserModelManager.getIns().playerUserVo2.mode == 3)
            {
               facade.sendNotification("nfSkillMode",{
                  "user":UserModelManager.getIns().playerUserVo2,
                  "check":1
               });
               facade.sendNotification("nfItemMode",{
                  "user":UserModelManager.getIns().playerUserVo2,
                  "check":1
               });
            }
         }
         openModule();
         if(bid > 0)
         {
            facade.sendNotification("cmdCreateBattle",bid);
         }
         if(_list.length > 0)
         {
            execute(_list.shift());
         }
      }
      
      private function onSailUpdateComplete(param1:Object) : void
      {
         if(param1.hasOwnProperty("sailingInfo"))
         {
            SailingModelManager.getIns().setData(param1.sailingInfo);
         }
      }
      
      private function openModule() : void
      {
         facade.sendNotification(Const.SYNC_DROP_COMPLETE,null,createModuleName);
      }
   }
}

