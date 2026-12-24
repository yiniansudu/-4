package models.managers
{
   import com.game.utils.Singleton;
   import com.ywxgame.models.manager.RechargeManager;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.constants.Const;
   import models.proxys.RequestProxy;
   import models.vo.PlayerInfoVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseListVo;
   import models.vo.module.AccountInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.players.BagVO;
   import modules.ApplicationFacade;
   import modules.achieve.model.AchieveModelManager;
   import modules.bodyStrong.model.BodyStrongModelManager;
   import modules.cloudLadder.model.CloudLadderProxy;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.double11.model.Double11Manager;
   import modules.personalShow.model.PSDataManager;
   import modules.petPk.model.PetPkModelManager;
   import modules.sword.model.SwordModelManager;
   import modules.systemset.model.SystemVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import modules.wardRobe.model.WardRobeManager;
   
   public class RecordNewManager extends Singleton
   {
      
      private var _rechargeAdd:Object;
      
      private var _clientStore:Object;
      
      private var _petTrain:Array = [];
      
      private var _petArena:Array = [];
      
      private var _petKongsanggu:Array = [];
      
      private var _shopBuyNum:Object;
      
      private var _task:Object;
      
      private var _resurgenceNum:int;
      
      private var _accountInfoVo:AccountInfoVo;
      
      private var _liveness:Object;
      
      private var _activeList:Object;
      
      private var _yuanxiaoCoin:int;
      
      private var _dungeonActivityCnt:int;
      
      private var _safeLev:int;
      
      private var _safeNPC:String;
      
      private var _criticiseTop1:int = 0;
      
      private var _data:Object = "无数据";
      
      private var _showWing:int = 2;
      
      private var _showZhouYin:int = 2;
      
      private var _showZhouYinSkill:int = 2;
      
      private var _rid:String;
      
      private var _openYiPan:Object;
      
      private var clearTime:Number;
      
      public var itemWareHouseMigrate:Object;
      
      public function RecordNewManager()
      {
         super();
      }
      
      public static function getIns() : RecordNewManager
      {
         return Singleton.getIns(RecordNewManager);
      }
      
      public function setRid(param1:String) : void
      {
         _rid = param1;
      }
      
      public function getRid() : String
      {
         return _rid;
      }
      
      public function set resurgenceNum(param1:int) : void
      {
         _resurgenceNum = param1;
      }
      
      public function showData() : void
      {
         Unify.log(_data);
      }
      
      public function setData(param1:Object) : void
      {
         _data = param1;
         _safeLev = int(param1.safeLev) || 0;
         _safeNPC = param1.safeNPC || "";
         if(param1.hasOwnProperty("dungeonActivityCnt"))
         {
            _dungeonActivityCnt = param1.dungeonActivityCnt;
         }
         if(!param1.hasOwnProperty("body"))
         {
            return;
         }
         delayData();
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.rid = param1.rid;
            NewGuidManager.clientStore = _clientStore;
            NewGuidManager.getIns()._guide.setDataNull();
            NewGuidManager.getIns().enter();
         }
      }
      
      private function delayData() : void
      {
         var _loc1_:PlayerInfoVO = null;
         var _loc3_:UserVO = null;
         if(ClickRoleHead.playerInfo == null)
         {
            setData(_data);
            return;
         }
         BodyStrongModelManager.getIns().clear();
         SwordModelManager.getIns().clear();
         DailyTaskManager.getIns().clear();
         var _loc2_:Object = _data;
         if(_loc2_.hasOwnProperty("showWing"))
         {
            _showWing = _loc2_.showWing;
         }
         if(_loc2_.hasOwnProperty("showSet") && _loc2_.showSet)
         {
            _showZhouYin = int(_loc2_.showSet.showZhouYin) || 2;
            _showZhouYinSkill = int(_loc2_.showSet.showZhouYinSkill) || 2;
         }
         Unify.log("safeLev=" + _loc2_.safeLev);
         Unify.log("_safeNPC=" + _loc2_.safeNPC);
         _criticiseTop1 = int(_loc2_.criticiseTop1) || 0;
         if(_loc2_.hasOwnProperty("rechargeAdd"))
         {
            rechargeAdd = _loc2_.rechargeAdd;
            RechargeManager.getIns().selectReward = rechargeAdd;
         }
         _clientStore = {};
         LocalHold.showMsg("缎带1");
         if(_loc2_.hasOwnProperty("clientStore"))
         {
            if(Unify.objLength(_loc2_.clientStore) > 0)
            {
               _clientStore = _loc2_.clientStore;
               if(_clientStore.hasOwnProperty("petTrain"))
               {
                  petTrain = _clientStore.petTrain;
               }
               if(_clientStore.hasOwnProperty("petArena"))
               {
                  petArena = _clientStore.petArena;
               }
               if(_clientStore.hasOwnProperty("petKongsanggu"))
               {
                  petKongsanggu = _clientStore.petKongsanggu;
               }
            }
         }
         initSetData();
         if(_loc2_.hasOwnProperty("shopBuyNum"))
         {
            _shopBuyNum = _loc2_.shopBuyNum;
         }
         if(_loc2_.hasOwnProperty("task"))
         {
            _task = _loc2_.task;
            _loc1_ = ClickRoleHead.playerInfo;
            ApplicationFacade.getInstance().sendNotification(Const.CMD_HANDLE_TASK,_loc1_);
         }
         if(_loc2_.hasOwnProperty("resurgenceNum"))
         {
            _resurgenceNum = _loc2_.resurgenceNum;
         }
         if(_loc2_.hasOwnProperty("accountInfo"))
         {
            _accountInfoVo = new AccountInfoVo();
            _accountInfoVo.buildFromObject(_loc2_.accountInfo);
         }
         if(_loc2_.hasOwnProperty("liveness"))
         {
            setLiveness(_loc2_.liveness);
         }
         if(_loc2_.hasOwnProperty("activeList"))
         {
            setActiveList(_loc2_.activeList);
         }
         LocalHold.showMsg("缎带3");
         if(_loc2_.hasOwnProperty("yuanxiaoCoin"))
         {
            setYuanxiaoCoin(_loc2_.yuanxiaoCoin);
         }
         if(_loc2_.hasOwnProperty("vipInfo"))
         {
            VipModelManager.getIns().setVipInfoDataByNew(_loc2_.vipInfo);
         }
         if(_loc2_.hasOwnProperty("body"))
         {
            BodyStrongModelManager.getIns().initData(_loc2_.body);
            Unify.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_lt");
         }
         if(_loc2_.hasOwnProperty("sword"))
         {
            SwordModelManager.getIns().initData(_loc2_.sword);
            SwordModelManager.getIns().initSwordYi(_loc2_);
            Unify.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_zxjz");
         }
         if(_loc2_.hasOwnProperty("achievementReward"))
         {
            AchieveModelManager.getIns().setAchievementReward(_loc2_.achievementReward);
         }
         if(_loc2_.hasOwnProperty("hasSocial"))
         {
            CommonConfig.hasSocial = _loc2_.hasSocial;
            CommonConfig.showPlayer = _loc2_.hasSocial;
            ApplicationFacade.getInstance().sendNotification("UPDATE_SOCIAL");
            ApplicationFacade.getInstance().sendNotification("CMD_CREATE_CHAT");
         }
         if(_loc2_.hasOwnProperty("dailyTask"))
         {
            DailyTaskManager.getIns().initTaskData(_loc2_.dailyTask);
         }
         if(_loc2_.hasOwnProperty("activityTask"))
         {
            ActivityTaskManager.getIns().initData(_loc2_.activityTask);
         }
         if(_loc2_.hasOwnProperty("dungeonActivityCnt"))
         {
            _dungeonActivityCnt = _loc2_.dungeonActivityCnt;
         }
         if(_loc2_.hasOwnProperty("landingInfo"))
         {
            LoginRewardOtherManager.getIns().initData(_loc2_.landingInfo);
         }
         if(_loc2_.hasOwnProperty("wardRobe"))
         {
            WardRobeManager.getIns().initData(_loc2_);
         }
         if(_loc2_.hasOwnProperty("feedDog"))
         {
            Double11Manager.getIns().initData(_loc2_.feedDog);
         }
         if(_loc2_.hasOwnProperty("likeUid"))
         {
            PSDataManager.getIns().likeUid = _loc2_.likeUid;
         }
         if(_loc2_.hasOwnProperty("openYiPan"))
         {
            _openYiPan = !!_loc2_.openYiPan;
         }
         if(_loc2_.hasOwnProperty("equipments"))
         {
            if(ClickRoleHead.playerInfo)
            {
               _loc3_ = ClickRoleHead.playerInfo.p1;
               if(_loc3_)
               {
                  _loc3_.equipments.buildFromWardRobe(_loc2_.equipments.p1);
                  if(_loc3_.children)
                  {
                     _loc3_.children.equipments.buildFromWardRobe(_loc2_.equipments.p1);
                  }
               }
               _loc3_ = ClickRoleHead.playerInfo.p2;
               if(_loc3_)
               {
                  _loc3_.equipments.buildFromWardRobe(_loc2_.equipments.p2);
                  if(_loc3_.children)
                  {
                     _loc3_.children.equipments.buildFromWardRobe(_loc2_.equipments.p1);
                  }
               }
            }
         }
         if(_loc2_.hasOwnProperty("cloudLadder"))
         {
            CloudLadderProxy.cloudLadder = _loc2_.cloudLadder;
         }
         if(_loc2_.hasOwnProperty("soulBag"))
         {
            if(ClickRoleHead.playerInfo)
            {
               ClickRoleHead.playerInfo.soulBag = new BagVO();
               ClickRoleHead.playerInfo.soulBag.buildFromObject(_loc2_.soulBag);
               ClickRoleHead.playerInfo.soulBeadBag = new BagVO();
               ClickRoleHead.playerInfo.soulBeadBag.buildFromObject(_loc2_.soulBeadBag);
            }
         }
         if(_loc2_.hasOwnProperty("yiPanBag"))
         {
            if(ClickRoleHead.playerInfo)
            {
               ClickRoleHead.playerInfo.yiPanBag = new BagVO();
               ClickRoleHead.playerInfo.yiPanBag.buildFromObject(_loc2_.yiPanBag);
            }
         }
         if(_loc2_.hasOwnProperty("horseList"))
         {
            if(ClickRoleHead.playerInfo)
            {
               ClickRoleHead.playerInfo.horseListVo = new HorseListVo();
               if(_loc2_.horseList)
               {
                  ClickRoleHead.playerInfo.horseListVo.itemCount = _loc2_.horseList.itemCount;
                  ClickRoleHead.playerInfo.horseListVo.buildFromObject(_loc2_.horseList);
               }
            }
         }
         LocalHold.showMsg("缎带4" + JSON.stringify(_loc2_.activityRechargeGem));
         if(_loc2_.hasOwnProperty("rechargeActivity"))
         {
            RechargeManager.getIns().rechargeActivity = _loc2_.rechargeActivity;
            RechargeManager.getIns().activityRechargeGem = _loc2_.activityRechargeGem;
            LocalHold.showMsg("缎带4" + _loc2_.activityRechargeGem[CommonConfig.rechargeClient]);
         }
         if(_loc2_.hasOwnProperty("oldPlayerReturn"))
         {
            ClickRoleHead.playerInfo.oldPlayerReturn = _loc2_.oldPlayerReturn;
            if(_loc2_.oldPlayerReturn.expiredTime > GameData.time && !_loc2_.oldPlayerReturn.reward["0"])
            {
               Unify.openModule("oldPlayer",1);
            }
         }
         if(_loc2_.hasOwnProperty("itemWareHouseMigrate"))
         {
            itemWareHouseMigrate = _loc2_.itemWareHouseMigrate;
         }
         EveryWeekManager.getIns().initData(_loc2_);
         Unify.sendNotification(Const.UPDATE_RECORD_NEW);
      }
      
      public function setYuanxiaoCoin(param1:int) : void
      {
         this._yuanxiaoCoin = param1;
      }
      
      public function setActiveList(param1:Object) : void
      {
         this._activeList = param1;
      }
      
      public function setLiveness(param1:Object) : void
      {
         this._liveness = param1;
         Unify.sendNotification(Const.UPDATE_BUTTON_LIGHT,"btn_hy");
      }
      
      public function get openYiPan() : Boolean
      {
         return _openYiPan;
      }
      
      public function set openYiPan(param1:Boolean) : void
      {
         _openYiPan = param1;
      }
      
      public function get resurgenceNum() : int
      {
         return _resurgenceNum;
      }
      
      public function get clientStore() : Object
      {
         return _clientStore;
      }
      
      public function get petTrain() : Array
      {
         return _petTrain;
      }
      
      public function set petTrain(param1:Array) : void
      {
         _petTrain = param1;
      }
      
      public function get petKongsanggu() : Array
      {
         return _petKongsanggu;
      }
      
      public function set petKongsanggu(param1:Array) : void
      {
         _petKongsanggu = param1;
      }
      
      public function get shopBuyNum() : Object
      {
         return _shopBuyNum;
      }
      
      public function get task() : Object
      {
         return _task;
      }
      
      public function removeTask() : void
      {
         _task = null;
      }
      
      public function get rechargeAdd() : Object
      {
         return _rechargeAdd;
      }
      
      public function set rechargeAdd(param1:Object) : void
      {
         _rechargeAdd = param1;
      }
      
      public function set petArena(param1:Array) : void
      {
         _petArena = param1;
         PetPkModelManager.getIns().entityIds = param1;
      }
      
      public function get accountInfoVo() : AccountInfoVo
      {
         return _accountInfoVo;
      }
      
      public function get liveness() : Object
      {
         return _liveness;
      }
      
      public function get activeList() : Object
      {
         return _activeList;
      }
      
      public function get yuanxiaoCoin() : int
      {
         return _yuanxiaoCoin;
      }
      
      public function get dungeonActivityCnt() : int
      {
         return _dungeonActivityCnt;
      }
      
      public function setDungeonActivityCnt(param1:int) : void
      {
         _dungeonActivityCnt = param1;
      }
      
      public function get safeLev() : int
      {
         return _safeLev;
      }
      
      public function get safeNPC() : Array
      {
         if(!_safeNPC)
         {
            CreateComponent.createAutoWarnBar("未下发 onSendRecord");
            _safeNPC = "";
         }
         return _safeNPC.split(";");
      }
      
      public function criticiseTop1Add() : void
      {
         _criticiseTop1 = 1;
      }
      
      public function get criticiseTop1() : int
      {
         return _criticiseTop1;
      }
      
      public function set showWing(param1:int) : void
      {
         _showWing = param1;
      }
      
      public function get showWing() : int
      {
         return _showWing;
      }
      
      public function set showZhouYin(param1:int) : void
      {
         _showZhouYin = param1;
      }
      
      public function get showZhouYin() : int
      {
         return _showZhouYin;
      }
      
      public function set showZhouYinSkill(param1:int) : void
      {
         _showZhouYinSkill = param1;
      }
      
      public function get showZhouYinSkill() : int
      {
         return _showZhouYinSkill;
      }
      
      private function initSetData() : void
      {
         var _loc1_:SystemVo = GameData.systemData.readSo();
         Unify.sendNotification(Const.CMD_GAME_QUALITY_CHANGE,_loc1_.gameQuality);
         Unify.sendNotification(Const.CMD_GAME_SOUND_CHANGE,_loc1_.gameSound);
         if(_loc1_.gameSound == 1)
         {
            Unify.sendNotification(Const.CMD_GAME_SOUND_CHANGE,2,String(_loc1_.soundEffect));
            Unify.sendNotification(Const.CMD_GAME_SOUND_CHANGE,3,String(_loc1_.soundBackground));
            Unify.sendNotification(Const.CMD_GAME_SOUND_CHANGE,4);
         }
         Unify.sendNotification("INFO_INIT_COMPLETE");
      }
      
      public function writeSetData(param1:String) : void
      {
         var _loc2_:RequestProxy = null;
         if(clientStore)
         {
            clientStore["SYS_SET"] = param1;
            _loc2_ = new RequestProxy();
            _loc2_.saveToServer("SYS_SET",param1);
         }
      }
      
      public function readSetData() : Object
      {
         var _loc1_:String = null;
         var _loc2_:Object = {};
         if(clientStore)
         {
            // Earlier offline saves stored SystemVo fields at the root of clientStore.
            _loc2_ = clientStore;
            if(clientStore.SYS_SET is Object && !(clientStore.SYS_SET is String)) return clientStore.SYS_SET;
            _loc1_ = clientStore["SYS_SET"];
            if(_loc1_)
            {
               try
               {
                  var decoded:Object = JSON.parse(_loc1_);
                  if(decoded) _loc2_ = decoded;
               }
               catch(e:*)
               {
                  Unify.log("JSON 出错");
               }
            }
         }
         return _loc2_;
      }
      
      public function get livenessIsRed() : Boolean
      {
         var _loc3_:Object = null;
         var _loc7_:int = 0;
         var _loc2_:Object = null;
         var _loc1_:int = 0;
         var _loc5_:Object = liveness.tasks;
         var _loc4_:Array = ItemVoManager.getIns().livenessRewardVos;
         for(var _loc6_ in _loc5_)
         {
            _loc3_ = _loc5_[_loc6_];
            if(_loc3_.isCompleted == 1)
            {
               return true;
            }
         }
         _loc7_ = 0;
         while(_loc7_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc7_];
            _loc1_ = int(_loc2_.id);
            if(_loc2_.type == 0 && liveness.dayActivePoint >= _loc1_)
            {
               if(!liveness.dayRewardHistory[_loc1_])
               {
                  return true;
               }
            }
            if(_loc2_.type == 1 && liveness.activePoint >= _loc2_.id)
            {
               if(!liveness.weekRewardHistory[_loc1_])
               {
                  return true;
               }
            }
            _loc7_++;
         }
         return false;
      }
      
      public function setClientStoreNull() : void
      {
         _clientStore = null;
      }
   }
}

