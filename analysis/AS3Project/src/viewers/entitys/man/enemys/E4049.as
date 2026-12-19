package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.skills.SkillParam;
   import models.skills.SkillRangeBuff;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class E4049 extends E404950
   {
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_2RangeBuff:SkillRangeBuff;
      
      public function E4049()
      {
         super();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect2_2")
         {
            if(_effect2_2RangeBuff)
            {
               param3 = getLocateTargetPosition();
            }
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect2_2")
         {
            _effect2_2 = _loc14_;
            if(!_effect2_2RangeBuff)
            {
            }
         }
         return _loc14_;
      }
      
      override public function releaseSkc(param1:SkillConfigVO, param2:Boolean = false, param3:Vector2D = null, param4:SkillParam = null) : void
      {
         var _loc5_:int = 0;
         super.releaseSkc(param1,param2,param3,param4);
         _loc5_ = 0;
         while(_loc5_ < skillControls.length)
         {
            if(skillControls[_loc5_] is SkillRangeBuff)
            {
               _effect2_2RangeBuff = skillControls[_loc5_];
            }
            _loc5_++;
         }
      }
      
      override public function getLocateTargetPosition() : Vector2D
      {
         var _loc1_:Vector2D = null;
         if(_effect2_2RangeBuff)
         {
            _loc1_ = _effect2_2RangeBuff.skillParam.cfg.fromPos;
            _loc1_.y = _effect2_2RangeBuff.skillParam.targetFixedPos[1];
            return _loc1_;
         }
         return new Vector2D(0,0);
      }
   }
}

