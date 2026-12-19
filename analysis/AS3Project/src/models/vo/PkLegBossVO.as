package models.vo
{
   import com.game.engine.character.ActionState;
   import com.game.utils.VoBasic;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.ManModelManager;
   import models.managers.ResourceManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PropVo;
   import models.vo.players.FightSkillVo;
   import modules.utils.CreateComponent;
   
   public class PkLegBossVO extends VoBasic
   {
      
      public var bossOpenTime:Number;
      
      public var countdownTime:Number;
      
      public var onEndBeforeIn:Boolean = false;
      
      public var hpMax:Number;
      
      public var id:int;
      
      public var userList:Vector.<UserVO> = new Vector.<UserVO>();
      
      public var rank:Array;
      
      public var bossHpMax:Number;
      
      public var playerCurrentDamage:Number = 0;
      
      public var Reward:Array;
      
      public var MyRankInd:int = 0;
      
      public var curLeagueBossUserNum:int;
      
      public function PkLegBossVO()
      {
         super();
      }
      
      public static function build(param1:Object) : PkLegBossVO
      {
         var _loc3_:int = 0;
         var _loc2_:UserVO = null;
         var _loc4_:PkLegBossVO = new PkLegBossVO();
         _loc4_.bossOpenTime = param1.bossStatus.bossOpenTime;
         _loc4_.countdownTime = param1.bossStatus.countdownTime;
         _loc4_.hpMax = param1.leagueBoss.hpMax;
         _loc4_.id = param1.leagueBoss.id;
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
         trace(_loc4_);
         return _loc4_;
      }
      
      public static function buildUvo(param1:Object) : UserVO
      {
         var _loc7_:SkillConfigVO = null;
         var _loc3_:String = null;
         var _loc5_:RoleConfigVO = null;
         var _loc9_:Array = null;
         var _loc4_:Object = null;
         var _loc6_:UserVO = new UserVO();
         _loc6_.buildFromObject(param1.p1Info);
         _loc6_.name = param1.name;
         _loc6_.userId = param1.userId;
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
      
      public function buildReward(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc2_:Object = null;
         var _loc4_:Object = null;
         Reward = [];
         MyRankInd = param1.rank;
         if(param1.hasOwnProperty("killRewardList"))
         {
            _loc3_ = {};
            _loc3_.type = 1;
            buildItem(_loc3_,param1.killRewardList);
            Reward.push(_loc3_);
         }
         if(param1.hasOwnProperty("rankRewardList"))
         {
            _loc2_ = {};
            _loc2_.type = 2;
            buildItem(_loc2_,param1.rankRewardList);
            Reward.push(_loc2_);
         }
         if(param1.hasOwnProperty("hurtRewardList"))
         {
            _loc4_ = {};
            _loc4_.type = 3;
            buildItem(_loc4_,param1.hurtRewardList);
            Reward.push(_loc4_);
         }
         trace("a");
      }
      
      private function buildItem(param1:Object, param2:Object) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Object = null;
         param1.items = [];
         if(param2.hasOwnProperty("items"))
         {
            _loc4_ = 0;
            while(_loc4_ < param2.items.length)
            {
               _loc3_ = {};
               _loc3_.id = param2.items[_loc4_].id;
               _loc3_.name = getName(_loc3_.id);
               _loc3_.num = param2.items[_loc4_].count;
               _loc3_.picUrl = getPic(_loc3_.id);
               param1.items.push(_loc3_);
               _loc4_++;
            }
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
         this.bossHpMax = param1.message.bossHpMax;
         this.rank = param1.message.rank;
         this.bossOpenTime = param1.message.bossOpenTime;
         this.countdownTime = param1.message.countdownTime;
         this.curLeagueBossUserNum = param1.message.curLeagueBossUserNum;
         if(!rank)
         {
            rank = [];
         }
      }
   }
}

