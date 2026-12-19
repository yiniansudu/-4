package models.configs
{
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   import models.GameData;
   import models.managers.BattleModelManager;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.UserVO;
   import models.vo.module.ItemVoManager;
   import modules.sword.model.SwordModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   
   public class LevelConfigVO extends VoBasic
   {
      
      public static const NEW_PLAYER:int = 1002;
      
      public static const NEW_PLAYER1024:int = 1024;
      
      public static const NEW_PLAYER1039:int = 1039;
      
      public var id:int;
      
      public var name:String;
      
      public var dungeonItem:Array;
      
      public var monsterID:Array;
      
      public var monsterNum:Array;
      
      public var rewardId:int;
      
      public var prevId:String;
      
      public var needLevel:int;
      
      public var mapURL:String;
      
      public var sceneStart:Vector.<int>;
      
      public var birthPoint:Point;
      
      public var boss:int;
      
      public var dailyCount:int;
      
      public var dailyCountMax:int;
      
      public var weekCountMax:int;
      
      public var width:Number;
      
      public var height:Number;
      
      public var avgClearTime:int;
      
      public var nextId:int;
      
      public var classType:String;
      
      public var isNewPlayer:Boolean;
      
      public var isCatch:Boolean;
      
      public var bgMusic:String;
      
      public var copyId:int;
      
      public var screenWidth:int;
      
      public var passNum:int;
      
      public var isHide:int;
      
      public var fromId:int;
      
      public var horseId:Number;
      
      public var specialDoor:int;
      
      public var clearType:int;
      
      public var bossId:int;
      
      public var night:Boolean;
      
      public var challengeAgain:int;
      
      public var level:int = 1;
      
      public var fu:int = 0;
      
      public var fu2:int = 0;
      
      public var noticeId:String = "-1";
      
      public var consumePointTicket:int;
      
      public var challengeAgainByTicket:int;
      
      public var resurrection:int;
      
      public var resurrectionPlace:Array;
      
      public var resurrectionTime:int;
      
      public var videoRole2001:String;
      
      public var videoRole2002:String;
      
      public var videoRole2003:String;
      
      public var videoRole2004:String;
      
      public var videoRole2005:String;
      
      public var videoRole20001:String;
      
      public var videoRole20002:String;
      
      public var videoRole:String;
      
      public var dungeonProp:int;
      
      public var equips:Array;
      
      public var canEquipSword:Boolean;
      
      public var fu3:int;
      
      public var fixedAttribute:int;
      
      public var consumePower:int;
      
      public var showItemId:String;
      
      public var difficult:int;
      
      public var icon:String;
      
      public var order:int;
      
      public var freeResurrection:Boolean;
      
      public var manhua:Array;
      
      public var fromLevelVo:LevelConfigVO;
      
      public var take:Array;
      
      public var closeSkill:Array;
      
      public var closeSuitSkill:Boolean;
      
      public var isCanNotUseShortKey:Boolean;
      
      public var closeSys:Boolean;
      
      public var closeSys_pet:Boolean;
      
      public var param:String;
      
      public var countDownTime:Number;
      
      public var paramObjc:Object;
      
      public var completeTime:int;
      
      public var ticket:int;
      
      public var shareDungeonID:String;
      
      public var bossName:String;
      
      public var dropName:String;
      
      public var dropId:String;
      
      private var _roleUserVo:Array = [];
      
      private var _directResurrection:int = -1;
      
      public var pmode:int;
      
      public var canCarryItemIds:Array;
      
      public var pantaoBag:Object;
      
      public var oldPass:int = -1;
      
      public function LevelConfigVO()
      {
         super();
      }
      
      public function get firstPass() : Boolean
      {
         return oldPass == 0 && passNum == 1;
      }
      
      public function get directResurrection() : int
      {
         if(_directResurrection == -1)
         {
            this._directResurrection = 0;
            if(this.paramObjc)
            {
               this._directResurrection = int(this.paramObjc.directResurrection) || 0;
            }
         }
         return this._directResurrection;
      }
      
      public function set directResurrection(param1:int) : void
      {
         this._directResurrection = param1;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         var _loc2_:String = null;
         _loc2_ = null;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc5_:Object = null;
         super.buildFormXML(param1);
         this.monsterID = [];
         _loc2_ = param1.monsterID.toString();
         if(_loc2_ != "")
         {
            monsterID = param1.monsterID.split(";");
         }
         this.monsterNum = [];
         _loc2_ = param1.monsterNum.toString();
         if(_loc2_ != "")
         {
            monsterNum = param1.monsterNum.split(";");
         }
         _loc2_ = param1.dungeonItem.toString();
         if(_loc2_ != "")
         {
            dungeonItem = param1.dungeonItem.split(";");
         }
         if(id == 1002 || id == 1024 || id == 1039)
         {
            isNewPlayer = true;
         }
         if(classType && classType.indexOf("Catch") > -1)
         {
            isCatch = true;
         }
         resurrectionPlace = [];
         if(param1.resurrectionPlace != "")
         {
            _loc4_ = param1.resurrectionPlace.split(",");
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               resurrectionPlace.push(new Point(_loc4_[_loc8_],_loc4_[_loc8_ + 1]));
               _loc8_ += 2;
            }
         }
         _loc2_ = param1.equips.toString();
         if(_loc2_ != "")
         {
            equips = [];
            _loc7_ = param1.equips.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc7_.length)
            {
               _loc3_ = _loc7_[_loc6_].split("|");
               equips.push(_loc3_);
               _loc6_++;
            }
         }
         _loc2_ = param1.take.toString();
         if(_loc2_ != "")
         {
            take = param1.take.split(";");
         }
         _loc2_ = param1.closeSkill.toString();
         if(_loc2_ != "")
         {
            closeSkill = param1.closeSkill.split(";");
         }
         if(this.param)
         {
            _loc5_ = JSON.parse(this.param);
            this.paramObjc = _loc5_;
         }
      }
      
      public function getCanEnterByMoney(param1:Boolean) : Boolean
      {
         var _loc2_:Boolean = getCanEnter(false);
         if(_loc2_ == false && this.consumePointTicket > 0)
         {
            return true;
         }
         return false;
      }
      
      public function getCanEnter_level(param1:Boolean) : Boolean
      {
         var _loc2_:int = UserModelManager.getIns().getMaxPlayerLevel();
         if(_loc2_ < needLevel)
         {
            if(param1)
            {
               CreateComponent.createAutoWarnBar("所需等级不足!");
            }
            return false;
         }
         return true;
      }
      
      public function getCanEnter_dungeonProp(param1:Boolean, param2:Boolean = true) : Boolean
      {
         if(this.dungeonProp > 0)
         {
            if(UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(this.dungeonProp) == null)
            {
               if(param1)
               {
                  CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getPropVoById(this.dungeonProp).name + " 不足");
               }
               return false;
            }
         }
         return true;
      }
      
      public function getCanEnter_equips(param1:Boolean) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc6_:String = null;
         var _loc5_:int = 0;
         var _loc3_:* = undefined;
         if(equips && equips.length > 0)
         {
            _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().hasEquips(equips);
            _loc2_ = Boolean(ItemVoManager.getIns().getMagicweaponVoById(equips[0][0]));
            _loc7_ = false;
            if(_loc2_ && UserModelManager.getIns().getCurretPlayerInfo().hasSkillAmulet(null))
            {
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().hasSkillAmulet(equips[0]);
               if(!_loc4_)
               {
                  _loc7_ = true;
               }
            }
            if(_loc2_ && _loc4_)
            {
               if(UserModelManager.getIns().getCurretPlayerInfo().hasAmulet() == false)
               {
                  _loc4_ = false;
               }
            }
            if(!_loc4_)
            {
               _loc6_ = "";
               _loc5_ = 0;
               while(_loc5_ < equips.length)
               {
                  _loc3_ = ItemVoManager.getIns().getEquipById(equips[_loc5_][0]);
                  _loc6_ += _loc3_;
                  if(_loc5_ < equips.length - 1)
                  {
                     _loc6_ += "、";
                  }
                  else
                  {
                     _loc6_ += "！";
                  }
                  _loc5_++;
               }
               if(_loc2_)
               {
                  if(_loc7_)
                  {
                     CreateComponent.createAutoWarnBar("进入该试炼，必须携带实战法宝" + _loc6_);
                  }
                  else
                  {
                     CreateComponent.createAutoWarnBar("进入该试炼，必须携带法宝" + _loc6_);
                  }
               }
               else
               {
                  CreateComponent.createAutoWarnBar("进入该试炼，必须携带" + _loc6_);
               }
               if(GameData.uid == 99181269 || GameData.uid == 9876 && false)
               {
               }
               return false;
            }
         }
         return true;
      }
      
      public function getCanEnter_equipSword(param1:Boolean) : Boolean
      {
         var _loc2_:Object = null;
         if(this.canEquipSword == false)
         {
            _loc2_ = SwordModelManager.getIns().getHasSword();
            if(_loc2_)
            {
               if(param1)
               {
                  CreateComponent.createAutoWarnBar("携带诛仙剑阵无法进入罗汉堂副本");
               }
               return false;
            }
         }
         return true;
      }
      
      public function getCanEnter_dailyCount(param1:Boolean) : Boolean
      {
         if(isPantao() || isPantao2())
         {
            if(this.remainNum < 1)
            {
               if(param1)
               {
                  CreateComponent.createAutoWarnBar("每日次数用尽！");
               }
               return false;
            }
            return true;
         }
         if(dailyCountMax > 0 && dailyCount >= dailyCountMax)
         {
            if(param1)
            {
               CreateComponent.createAutoWarnBar("每日次数用尽！");
            }
            return false;
         }
         return true;
      }
      
      public function getCanEnter_gameover(param1:Boolean) : Boolean
      {
         if(isPantao() || isPantao2())
         {
            if(this.remainNum < 1)
            {
               if(param1)
               {
                  CreateComponent.createAutoWarnBar("每日次数用尽！");
               }
               return false;
            }
            return true;
         }
         if(shareDungeonID)
         {
            if(this.remainNum < 1)
            {
               if(param1)
               {
                  CreateComponent.createAutoWarnBar("每日次数用尽！");
               }
               return false;
            }
            return this.remainNum > 0;
         }
         if(dailyCountMax > 0 && dailyCount >= dailyCountMax)
         {
            if(param1)
            {
               CreateComponent.createAutoWarnBar("每日次数用尽！");
            }
            return false;
         }
         return true;
      }
      
      public function getCanEnter_mijingHard(param1:Boolean) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:LevelConfigVO = null;
         if(isMiJingHard)
         {
            _loc3_ = this.weekCountMax;
            _loc2_ = 0;
            _loc5_ = 0;
            while(_loc5_ < 20)
            {
               _loc4_ = LevelModelManager.getIns().getLevelByID(90001 + _loc5_);
               if(_loc4_)
               {
                  _loc2_ += _loc4_.dailyCount;
               }
               _loc5_++;
            }
            _loc2_ = _loc3_ - _loc2_;
            if(_loc2_ <= 0)
            {
               if(param1)
               {
                  Unify.alert(0,"副本次数已用尽");
               }
               return false;
            }
         }
         return true;
      }
      
      public function getCanEnter_prevLevel(param1:Boolean) : Boolean
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:LevelConfigVO = null;
         var _loc2_:Array = prevId.split(";");
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc2_[_loc5_] = int(_loc2_[_loc5_]);
            _loc5_++;
         }
         if(_loc2_[0] != -1)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_.length)
            {
               _loc4_ = LevelModelManager.getIns().getLevelByID(_loc2_[_loc3_]);
               if(_loc4_.passNum < 1)
               {
                  if(param1)
                  {
                     CreateComponent.createAutoWarnBar("" + _loc4_.name + "未通过，无法进入" + this.name + "");
                  }
                  return false;
               }
               _loc3_++;
            }
         }
         return true;
      }
      
      public function getCanEnter(param1:Boolean, param2:Boolean = true) : Boolean
      {
         if(!getCanEnter_level(param1))
         {
            return false;
         }
         if(!getCanEnter_dungeonProp(param1))
         {
            return false;
         }
         if(!getCanEnter_equips(param1))
         {
            return false;
         }
         if(!getCanEnter_equipSword(param1))
         {
            return false;
         }
         if(this.isPantao() || this.isPantao2())
         {
            if(this.remainNum < 1)
            {
               return false;
            }
            return true;
         }
         if(!getCanEnter_dailyCount(param1))
         {
            return false;
         }
         if(!getCanEnter_mijingHard(param1))
         {
            return false;
         }
         if(!getCanEnter_prevLevel(param1))
         {
            return false;
         }
         return true;
      }
      
      public function Pass() : void
      {
         var _loc1_:LevelConfigVO = null;
         var _loc3_:int = int(passNum + 1);
         passNum = _loc3_;
         if(this.specialDoor > 0)
         {
            _loc1_ = LevelModelManager.getIns().getLevelByID(this.specialDoor);
            _loc1_.passNum = passNum;
         }
      }
      
      public function CanSeeOtherPlayerMove() : Boolean
      {
         if(id == 1007)
         {
            return true;
         }
         return false;
      }
      
      public function NeedSeeAllPlayer() : Boolean
      {
         if(id == 1007 || id == 4001 || id == 1004 || id == 4002 || id == 4003)
         {
            return true;
         }
         return false;
      }
      
      public function NeedSeePlayerSummon() : Boolean
      {
         if(id == 1007 || id == 1004)
         {
            return false;
         }
         return true;
      }
      
      public function addFU(param1:Number) : void
      {
         this.fu += param1;
         if(this.fu < 0)
         {
            this.fu = 0;
         }
         this.fu2 += param1;
      }
      
      public function isFU() : Boolean
      {
         return classType == "Fu";
      }
      
      public function isYunChuan() : Boolean
      {
         return classType == "YunChuan";
      }
      
      public function isZuoLu() : Boolean
      {
         return id == 6002 || id == 6102;
      }
      
      public function isLuoHan_HuanXI() : Boolean
      {
         return id == 6003 || id == 6103;
      }
      
      public function isLuoHan_JB() : Boolean
      {
         return id == 6004 || id == 6104;
      }
      
      public function isLuoHan_TuoTa() : Boolean
      {
         return id == 6005 || id == 6105;
      }
      
      public function isLuoHan_JinZuo() : Boolean
      {
         return id == 6006 || id == 6106;
      }
      
      public function isLuoHan_GuoJian() : Boolean
      {
         return id == 6007 || id == 6107;
      }
      
      public function isLuoHan_BuDai() : Boolean
      {
         return id == 6008 || id == 6108;
      }
      
      public function isLuoHan_DaXian() : Boolean
      {
         return id == 6009 || id == 6109;
      }
      
      public function isLuoHan_BaJiao() : Boolean
      {
         return id == 6010 || id == 6110;
      }
      
      public function isLuoHan_KanMeng() : Boolean
      {
         return id == 6011 || id == 6111;
      }
      
      public function isLuoHan_XianLong() : Boolean
      {
         return id == 6012;
      }
      
      public function isLuoHan_HuFu() : Boolean
      {
         return id == 6013 || id == 6113 || id == 6213;
      }
      
      public function isLuoHan_TanShou() : Boolean
      {
         return id == 6014 || id == 6114 || id == 6214;
      }
      
      public function isLuoHan_CanMei() : Boolean
      {
         return id == 6015;
      }
      
      public function isLuoHan_ChenShi() : Boolean
      {
         return id == 6016;
      }
      
      public function isLuoHan_XiaoShi() : Boolean
      {
         return id == 6017;
      }
      
      public function isLuoHan_WaEr() : Boolean
      {
         return id == 6018;
      }
      
      public function isLU() : Boolean
      {
         return classType == "LuXing";
      }
      
      public function isShou() : Boolean
      {
         return classType == "ShouXing";
      }
      
      public function isPK() : Boolean
      {
         return id == 1006 || id == 1032;
      }
      
      public function isPKSelf() : Boolean
      {
         return id == 1032;
      }
      
      public function isLeague() : Boolean
      {
         return id == 1007;
      }
      
      public function isYaoYuan() : Boolean
      {
         return id == 1011;
      }
      
      public function isSLC() : Boolean
      {
         return id == 33 || id == 330 || id == 8004;
      }
      
      public function get isMiJing() : Boolean
      {
         return id >= 9001 && id <= 9020;
      }
      
      public function get isMiJingHard() : Boolean
      {
         return id >= 90001 && id <= 90020;
      }
      
      public function isSeaWar() : Boolean
      {
         if(this.classType == "SeaWar")
         {
            return true;
         }
         return false;
      }
      
      public function isCombineBossLevel() : Boolean
      {
         if(BattleModelManager.getIns().getCombine().BossDungeonID == this.id)
         {
            return true;
         }
         return false;
      }
      
      public function isLegBoss() : Boolean
      {
         return id == 4001 || id == 4002 || id == 4003;
      }
      
      public function isXuMiS() : Boolean
      {
         return id == 1004;
      }
      
      public function isMutilPlayerMap() : Boolean
      {
         return id == 1004;
      }
      
      public function isQC() : Boolean
      {
         return id == 1013;
      }
      
      public function isCanEquMagicWeapon() : Boolean
      {
         if(isZuoLu() || isLuoHan_HuanXI() || isLuoHan_JB() || isLuoHan_TuoTa() || isLuoHan_JinZuo() || isLuoHan_GuoJian() || isLuoHan_BuDai() || isLuoHan_DaXian() || isLuoHan_BaJiao() || isLuoHan_KanMeng() || isLuoHan_XianLong() || isLuoHan_HuFu() || isLuoHan_TanShou() || isLuoHan_CanMei() || isLuoHan_ChenShi() || isLuoHan_XiaoShi() || isLuoHan_WaEr() || isDiZan_Baozhu() || isDiZan_BaoYin() || isDiZan_TanTuo())
         {
            return false;
         }
         return true;
      }
      
      public function isCanEnterHorse() : Boolean
      {
         if(isZuoLu() || isLuoHan_HuanXI() || isLuoHan_JB() || isLuoHan_TuoTa() || isLuoHan_JinZuo() || isLuoHan_GuoJian() || isLuoHan_BuDai() || isLuoHan_DaXian() || isLuoHan_BaJiao() || isLuoHan_KanMeng() || isLuoHan_XianLong() || isLuoHan_HuFu() || isLuoHan_TanShou() || isLuoHan_CanMei() || isLuoHan_ChenShi() || isLuoHan_XiaoShi() || isLuoHan_WaEr() || isDiZan_Baozhu() || isDiZan_BaoYin() || isDiZan_TanTuo())
         {
            return false;
         }
         if(this.paramObjc && this.paramObjc.hasOwnProperty("canEnterHorse"))
         {
            return this.paramObjc.canEnterHorse == 1;
         }
         return true;
      }
      
      public function isPetPk() : Boolean
      {
         return id == 1015;
      }
      
      public function isFixed() : Boolean
      {
         return fixedAttribute == 1;
      }
      
      public function isEm() : Boolean
      {
         return difficult == 1;
      }
      
      public function isWYRat() : Boolean
      {
         return classType == "TianShu";
      }
      
      public function isdiYu() : Boolean
      {
         return classType == "DiYu";
      }
      
      public function isShouWeiXumi() : Boolean
      {
         return classType == "Shouweixumi";
      }
      
      public function isNewSWXMReward() : Boolean
      {
         return id == 2126 || id == 2127;
      }
      
      public function isQianShou() : Boolean
      {
         return classType == "GuanYin";
      }
      
      public function isPetTrain() : Boolean
      {
         return classType == "PetTrain";
      }
      
      public function isPetTrainMain() : Boolean
      {
         return classType == "PetMain";
      }
      
      public function isSkyWar() : Boolean
      {
         return classType == "SW";
      }
      
      public function isNianShou() : Boolean
      {
         return classType == "NianshouA" || classType == "NianshouB";
      }
      
      public function isKongsang() : Boolean
      {
         return classType == "Kongsanggu";
      }
      
      public function isDiZan_Baozhu() : Boolean
      {
         return id == 6021;
      }
      
      public function isDiZan_BaoYin() : Boolean
      {
         return id == 6022 || id == 6023 || id == 6025;
      }
      
      public function isDiZan_TanTuo() : Boolean
      {
         return id == 6024;
      }
      
      public function onBuyRemainNumAfter() : void
      {
         var _loc3_:LevelConfigVO = null;
         var _loc4_:int = 0;
         var _loc2_:int = this.weekCountMax;
         var _loc1_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < 20)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(90001 + _loc4_);
            if(_loc3_)
            {
               _loc1_ += _loc3_.dailyCount;
            }
            _loc4_++;
         }
         if(_loc1_ >= _loc2_)
         {
            _loc3_ = LevelModelManager.getIns().getLevelByID(90001);
            _loc3_.dailyCount -= _loc1_ - _loc2_ + 1;
         }
      }
      
      public function get remainNum() : Number
      {
         var _loc4_:Array = null;
         var _loc6_:int = 0;
         var _loc3_:LevelConfigVO = null;
         var _loc2_:int = 0;
         if(shareDungeonID)
         {
            _loc4_ = shareDungeonID.split(";");
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = LevelModelManager.getIns().getLevelByID(_loc4_[_loc6_]);
               if(_loc3_)
               {
                  _loc2_ += _loc3_.dailyCount;
               }
               _loc6_++;
            }
         }
         else
         {
            _loc2_ = dailyCount;
         }
         var _loc1_:int = dailyCountMax > 0 ? dailyCountMax : weekCountMax;
         var _loc5_:Number = _loc1_ - _loc2_;
         return _loc5_ > 0 ? _loc5_ : 0;
      }
      
      public function addCount() : void
      {
         this.dailyCount -= 1;
      }
      
      public function isRole(param1:UserVO) : Boolean
      {
         return _roleUserVo.indexOf(param1) > -1;
      }
      
      public function addRole(param1:UserVO) : void
      {
         _roleUserVo.push(param1);
      }
      
      public function clearRole() : void
      {
         _roleUserVo.length = 0;
      }
      
      public function reset() : void
      {
         this._directResurrection = -1;
      }
      
      public function isCatchSprite() : Boolean
      {
         return this.id == 2135;
      }
      
      public function isSummonCL() : Boolean
      {
         return this.id == 2136 || this.id == 2137;
      }
      
      public function isSummonCL_train() : Boolean
      {
         return this.id == 2137;
      }
      
      public function isPantao() : Boolean
      {
         return this.id == 2138 || this.id == 2139;
      }
      
      public function isPantao2() : Boolean
      {
         return this.id == 2140 || this.id == 2141;
      }
   }
}

