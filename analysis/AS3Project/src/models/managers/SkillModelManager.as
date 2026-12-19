package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.proxys.SkillProxy;
   import models.vo.SkillConfigVO;
   import models.vo.module.SkillLevVo;
   import models.vo.players.FightSkillVo;
   import modules.ApplicationFacade;
   import modules.skill.model.SkillUpgradeModel;
   import modules.utils.Unify;
   
   public class SkillModelManager extends Singleton
   {
      
      private var _skillConfigDict:Dictionary;
      
      private var _skillNum:int = 0;
      
      private var _skillInsID:uint = 0;
      
      public function SkillModelManager()
      {
         super();
      }
      
      public static function getIns() : SkillModelManager
      {
         return Singleton.getIns(SkillModelManager);
      }
      
      public function init(param1:Dictionary) : void
      {
         _skillConfigDict = param1;
      }
      
      public function getSkillConfigVOByID(param1:uint) : SkillConfigVO
      {
         var _loc2_:SkillConfigVO = _skillConfigDict[param1];
         if(!_loc2_)
         {
            _loc2_ = SkillProxy(ApplicationFacade.getInstance().retrieveProxy("SkillProxy")).getSkillConfigVoById(param1);
            if(_loc2_)
            {
               _skillConfigDict[param1] = _loc2_;
            }
         }
         return _loc2_;
      }
      
      public function getSkillNum() : int
      {
         _skillNum = _skillNum + 1;
         return _skillNum;
      }
      
      public function get hasRed() : Boolean
      {
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc12_:FightSkillVo = null;
         var _loc13_:SkillLevVo = null;
         var _loc4_:int = 0;
         var _loc8_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Array = new Array(10001,10002,10003,10004,10005);
         var _loc11_:Vector.<FightSkillVo> = UserModelManager.getIns().getCurretPlayerInfo().currentUserVo.fightSkills;
         _loc9_ = 0;
         while(_loc9_ < _loc2_.length)
         {
            _loc5_ = 0;
            _loc6_ = int(_loc2_[_loc9_]);
            _loc7_ = 0;
            while(_loc7_ < _loc11_.length)
            {
               _loc12_ = _loc11_[_loc7_];
               if(_loc12_.skillId == _loc2_[_loc9_])
               {
                  _loc5_ = _loc12_.level;
                  break;
               }
               _loc7_++;
            }
            _loc13_ = SkillUpgradeModel.getIns().getSkillLev(_loc6_);
            if(_loc5_ < _loc13_.maxLevel)
            {
               _loc5_ += 1;
               _loc4_ = _loc13_.getConsumeSpirit(_loc5_);
               _loc8_ = _loc13_.getPropId(_loc5_);
               _loc1_ = _loc13_.getPropNum(_loc5_);
               _loc3_ = 0;
               if(_loc8_ > 0)
               {
                  _loc10_ = Unify.getItemNumById(_loc8_);
                  if(_loc10_ >= _loc1_)
                  {
                     _loc3_ = 1;
                  }
               }
               else
               {
                  _loc3_ = 1;
               }
               if(Unify.spirit >= _loc4_)
               {
                  _loc3_++;
               }
               if(_loc3_ == 2)
               {
                  return true;
               }
            }
            _loc9_++;
         }
         return false;
      }
   }
}

