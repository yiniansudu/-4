package models.managers
{
   import com.game.utils.Singleton;
   import models.configs.CommonConfig;
   import models.vo.PlayerInfoVO;
   import models.vo.RecordVO;
   import models.vo.ShipVO;
   import models.vo.UserVO;
   import models.vo.horse.HorseInfoVo;
   import models.vo.module.ItemVoManager;
   import models.vo.pet.PetInfoVo;
   import modules.ApplicationFacade;
   import modules.utils.CreateComponent;
   
   public class UserModelManager extends Singleton
   {
      
      public static const yutu1Id:int = 20001;
      
      public static const nezha1Id:int = 20002;
      
      public static const nezha2Id:int = 20007;
      
      public static const OPEN_PROFESSION_CHARS:Vector.<int> = new <int>[2004,2003,2002,2005,2001,20001,20002];
      
      public static const zuolu:Object = {
         "2001":[72],
         "2002":[72],
         "2003":[72],
         "2004":[74],
         "2005":[71],
         "2010":[71],
         "20001":[72],
         "20006":[71],
         "20002":[72],
         "20007":[71]
      };
      
      public static const huanxi:Object = {
         "2001":[74],
         "2002":[74],
         "2007":[74],
         "2003":[74],
         "2004":[73],
         "2005":[74],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const guojian:Object = {
         "2001":[72],
         "2006":[73],
         "2002":[72],
         "2007":[74],
         "2003":[74],
         "2008":[74],
         "2004":[72],
         "2009":[72],
         "2005":[71],
         "2010":[71],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const kanmeng:Object = {
         "2001":[72],
         "2006":[73],
         "2002":[74],
         "2007":[75],
         "2003":[72],
         "2008":[74],
         "2004":[74],
         "2009":[72],
         "2005":[71],
         "2010":[73],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const chenshi:Object = {
         "2001":[72],
         "2006":[73],
         "2002":[74],
         "2007":[74],
         "2003":[72],
         "2008":[74],
         "2004":[74],
         "2009":[72],
         "2005":[71],
         "2010":[73],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const daxian:Object = {
         "2001":[72],
         "2006":[73],
         "2002":[74],
         "2007":[74],
         "2003":[72],
         "2008":[74],
         "2004":[74],
         "2009":[72],
         "2005":[71],
         "2010":[73],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const xiaoshi:Object = {
         "2001":[73],
         "2006":[71],
         "2002":[71],
         "2007":[73],
         "2003":[71],
         "2008":[71],
         "2004":[71],
         "2009":[71],
         "2005":[73],
         "2010":[71],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const jubo:Object = {
         "2001":[73],
         "2002":[71],
         "2003":[72],
         "2004":[72],
         "2005":[72],
         "20001":[71],
         "20006":[71],
         "20002":[71],
         "20007":[73]
      };
      
      public static const tuota:Object = {
         "2001":[72],
         "2002":[72],
         "2007":[72],
         "2003":[72],
         "2008":[72],
         "2004":[74],
         "2009":[72],
         "2005":[71],
         "20001":[72],
         "20006":[71],
         "20002":[72],
         "20007":[71]
      };
      
      public static const jinzuo:Object = {
         "2001":[75],
         "2002":[75],
         "2007":[75],
         "2003":[74],
         "2008":[75],
         "2004":[75],
         "2009":[73],
         "2005":[75],
         "2010":[73],
         "20001":[73],
         "20006":[71],
         "20002":[71],
         "20007":[73]
      };
      
      public static const waer:Object = {
         "2001":[72],
         "2006":[73],
         "2002":[72],
         "2007":[74],
         "2003":[72],
         "2008":[74],
         "2004":[74],
         "2009":[72],
         "2005":[71],
         "2010":[71],
         "20001":[74],
         "20006":[71],
         "20002":[74],
         "20007":[73]
      };
      
      public static const baoyin:Object = {
         "2001":[73],
         "2006":[71],
         "2002":[71],
         "2007":[73],
         "2003":[71],
         "2008":[71],
         "2004":[71],
         "2009":[71],
         "2005":[73],
         "2010":[71],
         "20001":[71],
         "20006":[73],
         "20002":[73],
         "20007":[73]
      };
      
      public static const tantuo:Object = {
         "2001":[73],
         "2006":[74],
         "2002":[71],
         "2007":[73],
         "2003":[71],
         "2008":[71],
         "2004":[74],
         "2009":[73],
         "2005":[73],
         "2010":[71],
         "20001":[71],
         "20006":[73],
         "20002":[73],
         "20007":[73]
      };
      
      private var _playerUserVo:UserVO;
      
      private var _lastPlayerUserVo:UserVO;
      
      private var _playInfo:PlayerInfoVO;
      
      private var _uservo:UserVO;
      
      private var _rootPlayInfo:PlayerInfoVO;
      
      public var rootRecordIndex:int = -1;
      
      public var serverTime:Number = 0;
      
      public var townID:int = 1;
      
      private var _roleArr:Array = [2001,2002,2003,2004,2005,2006,2007,2008,2009,2010,2011,2012,2013,2014,2015];
      
      public function UserModelManager()
      {
         super();
         this._lastPlayerUserVo = new UserVO();
         if(UserModelManager.isOpenYutu())
         {
            _roleArr.push(20001,20006,20011);
            _roleArr.push(20002,20007,20012);
         }
      }
      
      public static function getIns() : UserModelManager
      {
         return Singleton.getIns(UserModelManager);
      }
      
      public static function hasOpenProfession(param1:int) : Boolean
      {
         return OPEN_PROFESSION_CHARS.indexOf(param1) > -1;
      }
      
      public static function canUseProfession(param1:int) : Boolean
      {
         return LevelModelManager.getIns().getLevelByID(16).passNum > 0;
      }
      
      public static function getProfessionChaId(param1:int, param2:int) : int
      {
         if(param2 == 3)
         {
            return param1 + 10;
         }
         return -1;
      }
      
      public static function isProfession2(param1:int) : Boolean
      {
         if(param1 == 20006 || param1 == 20007)
         {
            return true;
         }
         return param1 > 2005 && param1 < 2011;
      }
      
      public static function isOpenYutu() : Boolean
      {
         return true;
      }
      
      public function get playerUserVo1() : UserVO
      {
         if(!_playInfo)
         {
            return null;
         }
         return _playInfo.p1;
      }
      
      public function get playerUserVo2() : UserVO
      {
         if(!_playInfo)
         {
            return null;
         }
         return _playInfo.p2;
      }
      
      public function getCharName() : String
      {
         if(this._playerUserVo)
         {
            if(this._playerUserVo.charID == 2001 || this._playerUserVo.charID == 2002)
            {
               return "齐天";
            }
            if(this._playerUserVo.charID == 2003 || this._playerUserVo.charID == 2004)
            {
               return "三藏";
            }
            if(this._playerUserVo.charID == 2005 || this._playerUserVo.charID == 2006)
            {
               return "玉女";
            }
         }
         return "";
      }
      
      public function getNameByIsUnionServer(param1:String) : String
      {
         if(!param1)
         {
            return "";
         }
         var _loc2_:String = param1;
         if(_loc2_.indexOf(".") != -1)
         {
            _loc2_ = _loc2_.split(".")[1];
         }
         return _loc2_;
      }
      
      public function get lastPlayerUserVo() : UserVO
      {
         return _lastPlayerUserVo;
      }
      
      public function set lastPlayerUserVo(param1:UserVO) : void
      {
         _lastPlayerUserVo = param1;
      }
      
      public function init(param1:Object) : void
      {
         _rootPlayInfo = new PlayerInfoVO();
         _rootPlayInfo.buildFromObject(param1);
      }
      
      public function removeRootPlayInfo() : void
      {
         _rootPlayInfo = null;
      }
      
      public function getRootPlayInfo() : PlayerInfoVO
      {
         return _rootPlayInfo;
      }
      
      public function getRecord() : Vector.<RecordVO>
      {
         return _rootPlayInfo.records;
      }
      
      public function removeRecordByIndex(param1:int) : void
      {
         var _loc2_:RecordVO = _rootPlayInfo.records[param1];
         _loc2_.active = 0;
         _loc2_.p1 = null;
         _loc2_.p2 = null;
      }
      
      public function setCurretPlayerInfo(param1:PlayerInfoVO) : void
      {
         _playInfo = param1;
      }
      
      public function getCurretPlayerInfo() : PlayerInfoVO
      {
         return _playInfo;
      }
      
      public function addExp(param1:Number, param2:int = 0, param3:int = 0) : void
      {
         var _loc5_:UserVO = _playInfo["p1"];
         if(_loc5_.level < CommonConfig.levelMax)
         {
            _loc5_.experience += param1;
            _loc5_.updateExp();
            _loc5_.children.experience += param1;
            _loc5_.children.updateExp();
         }
         if(_loc5_.currentHorser)
         {
            if(_loc5_.currentHorser.level < CommonConfig.levelMax)
            {
               if(!_loc5_.currentHorser.canNotAddExp)
               {
                  _loc5_.currentHorser.experience += param1;
                  _loc5_.currentHorser.updateExp();
               }
            }
         }
         else if(_loc5_.children.currentHorser)
         {
            if(_loc5_.children.currentHorser.level < CommonConfig.levelMax)
            {
               if(!_loc5_.children.currentHorser.canNotAddExp)
               {
                  _loc5_.children.currentHorser.experience += param1;
                  _loc5_.children.currentHorser.updateExp();
               }
            }
         }
         if(_loc5_.currentPet)
         {
            if(_loc5_.currentPet.level < CommonConfig.levelMax)
            {
               _loc5_.currentPet.experience += param1;
               _loc5_.currentPet.updateExp();
            }
         }
         else if(_loc5_.children.currentPet)
         {
            if(_loc5_.children.currentPet.level < CommonConfig.levelMax)
            {
               _loc5_.children.currentPet.experience += param1;
               _loc5_.children.currentPet.updateExp();
            }
         }
         if(param2 > 0 && _loc5_.level < CommonConfig.levelMax)
         {
            _loc5_.experience += param2;
            _loc5_.updateExp();
            _loc5_.children.experience += param2;
            _loc5_.children.updateExp();
         }
         ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc5_);
         var _loc4_:UserVO = _playInfo["p2"];
         if(_loc4_)
         {
            if(_loc4_.level < CommonConfig.levelMax)
            {
               _loc4_.experience += param1;
               _loc4_.updateExp();
               _loc4_.children.experience += param1;
               _loc4_.children.updateExp();
            }
            if(_loc4_.currentHorser)
            {
               if(_loc4_.currentHorser.level < CommonConfig.levelMax && _loc4_.currentHorser.canNotAddExp == false)
               {
                  _loc4_.currentHorser.experience += param1;
                  _loc4_.currentHorser.updateExp();
               }
            }
            else if(_loc4_.children.currentHorser)
            {
               if(_loc4_.children.currentHorser.level < CommonConfig.levelMax && _loc4_.children.currentHorser.canNotAddExp == false)
               {
                  _loc4_.children.currentHorser.experience += param1;
                  _loc4_.children.currentHorser.updateExp();
               }
            }
            if(_loc4_.currentPet)
            {
               if(_loc4_.currentPet.level < CommonConfig.levelMax)
               {
                  _loc4_.currentPet.experience += param1;
                  _loc4_.currentPet.updateExp();
               }
            }
            else if(_loc4_.children.currentPet)
            {
               if(_loc4_.children.currentPet.level < CommonConfig.levelMax)
               {
                  _loc4_.children.currentPet.experience += param1;
                  _loc4_.children.currentPet.updateExp();
               }
            }
            if(param3 > 0 && _loc4_.level < CommonConfig.levelMax)
            {
               _loc4_.experience += param3;
               _loc4_.updateExp();
               _loc4_.children.experience += param3;
               _loc4_.children.updateExp();
            }
            ApplicationFacade.getInstance().sendNotification("nfPlayerInfoChange",_loc4_);
         }
      }
      
      public function addSpirit(param1:Number) : void
      {
         _playInfo.spirit += param1;
      }
      
      public function set totalSpirit(param1:Number) : void
      {
         _playInfo.spirit = param1;
      }
      
      public function getNextLevelExp(param1:int) : Number
      {
         if(!ItemVoManager.getIns().getExpVoByLevel(param1))
         {
            return 111;
         }
         return ItemVoManager.getIns().getExpVoByLevel(param1).upgradeEXP;
      }
      
      public function getMaxPlayerLevel() : int
      {
         var _loc1_:int = 0;
         if(_playInfo.pMode == 1)
         {
            return playerUserVo1.level;
         }
         return int(Math.max(playerUserVo1.level,playerUserVo2.level));
      }
      
      public function onStart() : void
      {
         var _loc1_:HorseInfoVo = null;
         var _loc4_:PetInfoVo = null;
         var _loc6_:PetInfoVo = null;
         var _loc5_:int = 0;
         if(UserModelManager.getIns().getCurretPlayerInfo())
         {
            _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(1);
            if(_loc1_)
            {
               _loc1_.horseConfigVo.fatigue = 0;
            }
            _loc1_ = UserModelManager.getIns().getCurretPlayerInfo().getCurrentHorse(2);
            if(_loc1_)
            {
               _loc1_.horseConfigVo.fatigue = 0;
            }
            _loc4_ = getCurretPlayerInfo().getCurrentPet(1);
            if(_loc4_)
            {
               for each(var _loc3_ in _loc4_.petSkillVos)
               {
                  _loc3_.cd = 0;
               }
            }
            _loc4_ = getCurretPlayerInfo().getCurrentPet(2);
            if(_loc4_)
            {
               for each(var _loc2_ in _loc4_.petSkillVos)
               {
                  _loc2_.cd = 0;
               }
            }
            _loc5_ = 0;
            while(_loc5_ < getCurretPlayerInfo().petListVo.petInfoVos.length)
            {
               _loc6_ = getCurretPlayerInfo().petListVo.petInfoVos[_loc5_];
               _loc6_.isDie = false;
               _loc6_.hp = _loc6_.petConfigVo.hpMax;
               _loc5_++;
            }
         }
      }
      
      public function checkIsMeChar(param1:int) : Boolean
      {
         if(playerUserVo1.charID == param1 || playerUserVo1.children.charID == param1)
         {
            return true;
         }
         if(playerUserVo2 && (playerUserVo2.charID == param1 || playerUserVo2.children.charID == param1))
         {
            return true;
         }
         return false;
      }
      
      public function checkMoney(param1:Number, param2:Boolean = true) : Boolean
      {
         if(param1 > getCurretPlayerInfo().pointTicket)
         {
            if(param2)
            {
               CreateComponent.createAutoWarnBar("",3,49);
            }
            return false;
         }
         return true;
      }
      
      public function isMe(param1:UserVO) : Boolean
      {
         if(param1.entitieId == playerUserVo1.entitieId)
         {
            return true;
         }
         if(playerUserVo2 && param1.entitieId == playerUserVo2.entitieId)
         {
            return true;
         }
         return false;
      }
      
      public function getShip(param1:int) : ShipVO
      {
         return getCurretPlayerInfo().getCurrentShip(param1);
      }
      
      public function isRole(param1:int) : Boolean
      {
         return _roleArr.indexOf(param1) > -1;
      }
      
      public function isRoleAndMonster(param1:int) : Boolean
      {
         var _loc2_:Boolean = _roleArr.indexOf(param1) > -1;
         if(_loc2_ == false)
         {
            _loc2_ = [3027,3407,3413].indexOf(param1) > -1;
         }
         return _loc2_;
      }
      
      public function updatePet() : void
      {
         if(playerUserVo1 && playerUserVo1.currentPet)
         {
            playerUserVo1.currentPet.refreshPet();
         }
         if(playerUserVo2 && playerUserVo2.currentPet)
         {
            playerUserVo2.currentPet.refreshPet();
         }
      }
      
      public function updateHorse() : void
      {
      }
      
      public function getProfessionCharId(param1:int) : int
      {
         return param1 + 5;
      }
   }
}

