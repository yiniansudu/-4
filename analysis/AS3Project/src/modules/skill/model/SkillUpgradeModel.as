package modules.skill.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.SkillModelManager;
   import models.managers.UserModelManager;
   import models.vo.PlayerInfoVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import models.vo.module.SkillAwakeningVo;
   import models.vo.module.SkillLevVo;
   import models.vo.module.SkillPassiveVo;
   import models.vo.players.FightSkillVo;
   
   public class SkillUpgradeModel extends Singleton
   {
      
      private var _skillBigNames:Array = new Array(["棍系","拳系"],["杖系","经系"],["耙系","钝系"],["铲系","弓系"],["枪系","剑系"],["杵系","刀系"],["枪系","圈系"]);
      
      private var _skillLevDic:Dictionary;
      
      private var _skillPassiveDic:Dictionary;
      
      public var skillIconDic:Dictionary = new Dictionary();
      
      public var skillLevVos:Vector.<SkillLevVo> = new Vector.<SkillLevVo>();
      
      public var skillAwakeningVos:Vector.<SkillAwakeningVo> = new Vector.<SkillAwakeningVo>();
      
      public var skillPassiveVos:Vector.<SkillPassiveVo> = new Vector.<SkillPassiveVo>();
      
      public var skillPoint:int = 1;
      
      public function SkillUpgradeModel()
      {
         super();
      }
      
      public static function getIns() : SkillUpgradeModel
      {
         return Singleton.getIns(SkillUpgradeModel);
      }
      
      public function get skillBigNames() : Array
      {
         return _skillBigNames;
      }
      
      public function getSkillLev(param1:int) : SkillLevVo
      {
         var _loc3_:SkillLevVo = null;
         var _loc2_:int = 0;
         if(_skillLevDic == null)
         {
            _skillLevDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < skillLevVos.length)
            {
               _loc3_ = skillLevVos[_loc2_];
               if(_skillLevDic[_loc3_.id] == null)
               {
                  _skillLevDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
            skillLevVos.length = 0;
            skillLevVos = null;
         }
         return _skillLevDic[param1];
      }
      
      public function getSkillPassive(param1:int) : SkillPassiveVo
      {
         var _loc3_:SkillPassiveVo = null;
         var _loc2_:int = 0;
         if(_skillPassiveDic == null)
         {
            _skillPassiveDic = new Dictionary();
            _loc2_ = 0;
            while(_loc2_ < skillPassiveVos.length)
            {
               _loc3_ = skillPassiveVos[_loc2_];
               if(_skillPassiveDic[_loc3_.id] == null)
               {
                  _skillPassiveDic[_loc3_.id] = _loc3_;
               }
               _loc2_++;
            }
            skillPassiveVos.length = 0;
            skillPassiveVos = null;
         }
         return _skillPassiveDic[param1];
      }
      
      public function getSkillAwakening(param1:int) : SkillAwakeningVo
      {
         var _loc3_:SkillAwakeningVo = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < skillAwakeningVos.length)
         {
            _loc3_ = skillAwakeningVos[_loc2_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc2_++;
         }
         return null;
      }
      
      public function getSkillConfigVOByID(param1:uint) : SkillConfigVO
      {
         return SkillModelManager.getIns().getSkillConfigVOByID(param1);
      }
      
      public function getUserFightSkillVo(param1:UserVO) : Vector.<FightSkillVo>
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:FightSkillVo = null;
         var _loc5_:Vector.<FightSkillVo> = new Vector.<FightSkillVo>();
         var _loc2_:Array = new Array(10001,10002,10003,10004,10005);
         var _loc4_:Vector.<FightSkillVo> = param1.fightSkills;
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc6_];
               if(_loc3_.skillId == _loc2_[_loc8_])
               {
                  _loc5_.push(_loc3_);
               }
               _loc6_++;
            }
            _loc8_++;
         }
         var _loc7_:Array = [];
         _loc7_.push(param1.configVo.effect1);
         _loc7_.push(param1.configVo.effect2);
         _loc7_.push(param1.configVo.effect3);
         _loc7_.push(param1.configVo.effect4);
         _loc7_.push(param1.configVo.effect5);
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc6_ = 0;
            while(_loc6_ < _loc4_.length)
            {
               _loc3_ = _loc4_[_loc6_];
               if(_loc3_.skillId == _loc7_[_loc8_])
               {
                  _loc5_.push(_loc3_);
               }
               _loc6_++;
            }
            _loc8_++;
         }
         return _loc5_;
      }
      
      public function isSkillWarn() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc2_:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
         var _loc3_:Vector.<FightSkillVo> = getUserFightSkillVo(_loc2_.p1);
         if(_loc2_.p2)
         {
            _loc3_ = _loc3_.concat(getUserFightSkillVo(_loc2_.p2));
         }
         for each(var _loc4_:FightSkillVo in _loc3_)
         {
            if(_loc4_.level >= 1)
            {
               return false;
            }
         }
         if(_loc2_.spirit >= 30)
         {
            return true;
         }
         return false;
      }
      
      public function getFightSkillVoByid(param1:int) : FightSkillVo
      {
         var _loc3_:Vector.<FightSkillVo> = undefined;
         var _loc4_:int = 0;
         var _loc2_:FightSkillVo = null;
         if(skillPoint == 1)
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.fightSkills;
         }
         else
         {
            _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.children.fightSkills;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc4_];
            if(_loc2_.skillId == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
      }
   }
}

