package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class ArrowSkill3 extends SkillEntity
   {
      
      private var _d:int;
      
      public function ArrowSkill3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function updateDirection(param1:int) : void
      {
         var _loc2_:Number = NaN;
         super.updateDirection(param1);
         if(skillConfigVo.arrow == 1)
         {
            _nowAnimation.scaleX = 1;
            _loc2_ = Math.atan2(skillConfigVo.shootSpeedY,skillConfigVo.shootSpeedX);
            _loc2_ = _loc2_ * 180 / 3.141592653589793;
            if(skillConfigVo.shootSpeedX < 0)
            {
               _loc2_ = 180 - _loc2_;
               _nowAnimation.scaleX = -1;
            }
            display.rotation = _loc2_;
         }
      }
      
      override public function updateDisplay() : void
      {
         var _loc1_:Number = NaN;
         super.updateDisplay();
         if(skillConfigVo.arrow == 1)
         {
            _loc1_ = Math.atan2(skillConfigVo.shootSpeedY,skillConfigVo.shootSpeedX);
            _loc1_ = _loc1_ * 180 / 3.141592653589793;
            if(skillConfigVo.shootSpeedX < 0)
            {
               _loc1_ += 180;
            }
            display.rotation = _loc1_;
         }
      }
      
      override public function setD(param1:Object) : void
      {
         this._d = param1 as int;
      }
   }
}

