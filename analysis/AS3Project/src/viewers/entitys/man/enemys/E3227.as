package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3227 extends MonsterEntity
   {
      
      private static const eff1moveArr1:Array = [10,18];
      
      private static const eff1moveArr2:Array = [39,47];
      
      private var _eff22:Boolean;
      
      private var _skillConfigVo1:SkillConfigVO;
      
      public function E3227()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame >= eff1moveArr1[0] && nowAnimation.currentFrame <= eff1moveArr1[1])
            {
               maxVelocity.x = _skillConfigVo1.shootSpeedX;
               body.velocity.setxy(_skillConfigVo1.shootSpeedX * this.direction,0);
            }
            else if(nowAnimation && nowAnimation.currentFrame >= eff1moveArr2[0] && nowAnimation.currentFrame <= eff1moveArr2[1])
            {
               maxVelocity.x = _skillConfigVo1.shootSpeedX;
               body.velocity.setxy(_skillConfigVo1.shootSpeedX * this.direction,0);
            }
         }
         else if(currentActionState == 72 && nowAnimation && nowAnimation.currentFrame >= 45)
         {
            addEfff22();
         }
         super.advanceTime(param1);
      }
      
      private function addEfff22() : void
      {
         if(_eff22)
         {
            return;
         }
         _eff22 = true;
         addSKillEntity("effect2_1",skillConfigVo,this.position.clone(),true,this.userVo.campId);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo;
         }
      }
      
      override protected function skill2() : void
      {
         _eff22 = false;
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
   }
}

