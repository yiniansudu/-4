package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3304 extends MonsterEntity
   {
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3304()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _eff3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 73)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 40)
            {
               addeff3();
            }
         }
         super.advanceTime(param1);
      }
      
      private function addeff3() : void
      {
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Vector2D = this.position.clone();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         this.bodyPosition.setxy(_loc2_.x,480);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function onBeginSkil() : void
      {
         if(currentActionState == 73)
         {
         }
         super.onBeginSkil();
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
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
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         if(param3 && _skillConfigVo2)
         {
            if(param3.id == _skillConfigVo2.id)
            {
               createMyBuffBySkillConfigVo(_skillConfigVo2);
            }
         }
      }
      
      override public function createMyBuff() : void
      {
         if(this.skillConfigVo && this.skillConfigVo.myBuff)
         {
            if(currentActionState == 72)
            {
               return;
            }
         }
         super.createMyBuff();
      }
   }
}

