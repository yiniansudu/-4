package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3280 extends MonsterEntity
   {
      
      public function E3280()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
         if(skillConfigVo.moveSpeed == 0)
         {
            skillConfigVo.moveSpeed = skillConfigVo.shootSpeedX;
         }
         var _loc4_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc1_:Vector2D = this.position.clone();
         if(_loc4_)
         {
            _loc1_ = _loc4_.position.clone();
         }
         var _loc3_:Vector2D = _loc1_.subtract(this.position);
         var _loc2_:Number = skillConfigVo.moveSpeed;
         skillConfigVo.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * _loc2_);
         skillConfigVo.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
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
   }
}

