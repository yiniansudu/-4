package models.vo
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.character.ActionState;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.VoBasic;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.FightSkillVo;
   import modules.utils.CreateComponent;
   
   public class LeagueBossVO extends VoBasic implements IAnimatable
   {
      
      private static var _ins:LeagueBossVO;
      
      public var bossOpenTime:Number;
      
      public var countdownTime:Number;
      
      public var onEndBeforeIn:Boolean = false;
      
      public var hpMax:Number;
      
      public var userList:Vector.<Object> = new Vector.<Object>();
      
      public var rank:Array;
      
      public var bossHp:Number;
      
      public var bossHpMax:Number;
      
      public var playerCurrentDamage:Number = 0;
      
      public var Reward:Array;
      
      public var MyRankInd:int = 0;
      
      public var userNum:int;
      
      public var serverTime:Number;
      
      public var endTime:Number;
      
      public var bossId:int;
      
      public var bossIndex:int;
      
      public var bossLv:int;
      
      public var id:int;
      
      private var waitServerTime:Number = 0;
      
      private var _boss:UserVO;
      
      public var onFinishLeagueBossCopy:Object;
      
      public var buffIds:Array;
      
      public function LeagueBossVO()
      {
         super();
      }
      
      public static function buildUvo(param1:Object) : UserVO
      {
         var _loc7_:SkillConfigVO = null;
         var _loc3_:String = null;
         var _loc5_:RoleConfigVO = null;
         var _loc9_:Array = null;
         var _loc4_:Object = null;
         var _loc6_:UserVO = new UserVO();
         _loc6_.buildFromObject(param1.p1 || param1.p2);
         _loc6_.name = param1.name;
         _loc6_.userId = param1.uid;
         _loc6_.campId = 1;
         _loc6_.ps = 1;
         _loc6_.type = "role";
         _loc6_.isPKBoss = true;
         _loc6_.isPk = true;
         _loc6_.isFriend = true;
         _loc6_.hp = _loc6_.hpMax = _loc6_.hpMax * CommonConfig.hpMaxRate * 1;
         _loc6_.protectedData.setValue("hp",_loc6_.hp);
         _loc6_.protectedData.setValue("hpMax",_loc6_.hpMax);
         _loc6_.reHP *= CommonConfig.hpMaxRate;
         _loc6_.protectedData.setValue("reHP",_loc6_.reHP);
         _loc6_.mode = 1;
         _loc6_.x = _loc6_.y = -1;
         if(UserModelManager.getIns().isRole(_loc6_.charID) == false)
         {
            CreateComponent.createAutoWarnBar(_loc6_.name + "uvo.charID=" + _loc6_.charID,10);
         }
         _loc5_ = ManModelManager.getIns().getManById(_loc6_.charID,"role");
         _loc5_ = _loc5_.clone();
         _loc5_.fightConfig = _loc5_.fightConfig.clone();
         _loc6_.configVo = _loc5_;
         for(_loc3_ in _loc6_.configVo.skills)
         {
            _loc7_ = _loc6_.configVo.skills[_loc3_];
            _loc7_.level = 1;
            _loc7_.level2 = 11;
            if(_loc3_.indexOf("ttack") > -1)
            {
               _loc7_.level = 1;
               _loc7_.level2 = 11;
            }
         }
         for each(var _loc2_:FightSkillVo in _loc6_.fightSkills)
         {
            for each(_loc7_ in _loc6_.configVo.skills)
            {
               if(_loc7_.id == _loc2_.skillId)
               {
                  _loc7_.level = _loc2_.level;
                  _loc7_.level2 = _loc2_.level + 10;
                  _loc7_.updateBuff();
                  _loc7_.awakeSKId = _loc2_.awakeSkId;
                  _loc7_.awakeSkLev = _loc2_.awakeSkLev;
                  break;
               }
            }
         }
         _loc6_.keyBoard.setKey(87,22);
         _loc6_.keyBoard.setKey(65,23);
         _loc6_.keyBoard.setKey(83,21);
         _loc6_.keyBoard.setKey(68,24);
         _loc6_.keyBoard.setKey(74,41);
         _loc6_.keyBoard.setKey(75,6);
         _loc6_.keyBoard.setKey(32,ActionState.WU_SHUAN);
         _loc6_.keyBoard.setKey(72,1002);
         _loc6_.keyBoard.setKey(80,1003);
         _loc6_.keyBoard.setKey(89,71);
         _loc6_.keyBoard.setKey(85,72);
         _loc6_.keyBoard.setKey(73,73);
         _loc6_.keyBoard.setKey(79,74);
         _loc6_.keyBoard.setKey(76,75);
         _loc6_.keyBoard.setKey(90,200);
         var _loc8_:Array = GameData.systemData.readp1SkillKeysSo();
         var _loc10_:int = 0;
         if(_loc8_ == null || _loc8_ && _loc8_.length == 0)
         {
            _loc9_ = [];
            _loc9_.push({
               "keyCode":89,
               "ac":71
            });
            _loc9_.push({
               "keyCode":85,
               "ac":72
            });
            _loc9_.push({
               "keyCode":73,
               "ac":73
            });
            _loc9_.push({
               "keyCode":79,
               "ac":74
            });
            _loc9_.push({
               "keyCode":76,
               "ac":75
            });
            GameData.systemData.writep1SkillKeysSo(_loc9_);
         }
         else
         {
            _loc10_ = 0;
            while(_loc10_ < _loc8_.length)
            {
               _loc4_ = _loc8_[_loc10_];
               _loc6_.keyBoard.setKey(_loc4_.keyCode,_loc4_.ac);
               _loc10_++;
            }
         }
         return _loc6_;
      }
      
      public static function getIns() : LeagueBossVO
      {
         if(_ins == null)
         {
            _ins = new LeagueBossVO();
         }
         return _ins;
      }
      
      public function init(param1:Object) : LeagueBossVO
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         var _loc4_:LeagueBossVO = this;
         _loc4_.serverTime = param1.serverTime;
         _loc4_.endTime = param1.endTime;
         _loc4_.bossId = param1.bossId;
         _loc4_.bossIndex = param1.bossIndex;
         _loc4_.bossLv = param1.bossLv;
         _loc4_.id = param1.bossId;
         _loc4_.bossOpenTime = param1.bossStatus.bossOpenTime;
         _loc4_.countdownTime = param1.bossStatus.countdownTime;
         if(param1.userList)
         {
            _loc3_ = 0;
            while(_loc3_ < param1.userList.length)
            {
               _loc2_ = PkLegBossVO.buildUvo(param1.userList[_loc3_]);
               _loc4_.userList.push(_loc2_);
               _loc3_++;
            }
         }
         if(param1.bossStatus)
         {
            _loc4_.buffIds = param1.bossStatus.buffIds || [];
         }
         return _loc4_;
      }
      
      public function buildReward(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = null;
         var _loc4_:Object = null;
         Reward = [];
         MyRankInd = param1.rank;
         if(param1.hasOwnProperty("defeatReward"))
         {
            _loc3_ = {};
            _loc3_.type = 1;
            buildItem(_loc3_,param1.defeatReward);
            Reward.push(_loc3_);
         }
         if(param1.hasOwnProperty("rankReward"))
         {
            _loc2_ = {};
            _loc2_.type = 2;
            buildItem(_loc2_,param1.rankReward);
            Reward.push(_loc2_);
         }
         if(param1.hasOwnProperty("joinReward"))
         {
            _loc4_ = {};
            _loc4_.type = 3;
            buildItem(_loc4_,param1.joinReward);
            Reward.push(_loc4_);
         }
      }
      
      private function buildItem(param1:Object, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         param1.items = [];
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            _loc3_ = {};
            _loc3_.id = param2[_loc4_].itemId;
            _loc3_.name = getName(_loc3_.id);
            _loc3_.num = int(param2[_loc4_].num);
            _loc3_.picUrl = getPic(_loc3_.id);
            param1.items.push(_loc3_);
            _loc4_++;
         }
      }
      
      private function getName(param1:Number) : String
      {
         var _loc2_:PropVo = ItemVoManager.getIns().getPropVoById(param1);
         if(!_loc2_)
         {
            throw new Error("PropVo=null__drovo.id=" + param1);
         }
         return _loc2_.name;
      }
      
      private function getPic(param1:Number) : String
      {
         var _loc3_:PropVo = ItemVoManager.getIns().getPropVoById(param1);
         if(!_loc3_)
         {
            throw new Error("PropVo=null__drovo.id=" + param1);
         }
         var _loc2_:ResourceVO = ResourceManager.getIns().getResourcesByID(_loc3_.resourceId);
         return _loc2_.getPic50URL();
      }
      
      public function Rank(param1:Object) : void
      {
         this.rank = param1.rank;
         this.userNum = param1.userNum;
         if(!rank)
         {
            rank = [];
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(isNaN(this.endTime))
         {
            return;
         }
         this.waitServerTime += param1;
         this.serverTime += param1;
         this.countdownTime = this.endTime - this.serverTime;
         if(this.countdownTime < 0)
         {
            this.countdownTime = 0;
         }
         if(waitServerTime >= 5000)
         {
            waitServerTime -= 5000;
            DateModelManager.getIns().getServerTime(this.onServerTimeBack);
         }
      }
      
      public function addUsers(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            this.userList.push(param1[_loc2_].userdata);
            _loc2_++;
         }
      }
      
      public function removeUsers(param1:*) : void
      {
         var _loc2_:int = 0;
         _loc2_ = userList.length - 1;
         while(_loc2_ >= 0)
         {
            if(userList[_loc2_].uid == param1)
            {
               userList.splice(_loc2_,1);
            }
            _loc2_--;
         }
         SimpleTextLog.getIns().log2("userList.len=" + userList.length);
      }
      
      private function onServerTimeBack(param1:Object) : void
      {
         param1;
         if(param1.serverTime)
         {
            this.serverTime = param1.serverTime;
         }
      }
      
      public function setBoss(param1:UserVO) : void
      {
         this._boss = param1;
      }
      
      public function updateHp(param1:Number) : void
      {
         this.bossHp = param1;
         if(_boss)
         {
            _boss.setHP(param1);
         }
      }
      
      public function end(param1:Object) : void
      {
         this.onFinishLeagueBossCopy = param1;
      }
      
      public function clear() : void
      {
         this._boss = null;
         this.userList.length = 0;
         this.bossId = 0;
         this.Reward = null;
         this.endTime = NaN;
         this.bossHp = NaN;
         this.rank = null;
         this.onFinishLeagueBossCopy = null;
      }
   }
}

