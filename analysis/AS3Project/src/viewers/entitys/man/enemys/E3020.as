package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3020 extends MonsterEntity
   {
      
      private var _skillConfigVo1:SkillConfigVO;
      
      private var _skill1:Boolean;
      
      private var _skill2:Boolean;
      
      public function E3020()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(param1 == 71)
         {
            _skill1 = true;
         }
         if(param1 == 72)
         {
            _skill2 = true;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         var _loc4_:Vector2D = null;
         super.skill1();
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         if(!_skillConfigVo1)
         {
            _skillConfigVo1 = skillConfigVo.clone();
         }
         if(_loc3_)
         {
            _loc4_ = _loc3_.position;
         }
         var _loc2_:Vector2D = _loc4_.subtract(this.position);
         _loc2_ = _loc2_.normalize();
         var _loc1_:Number = _skillConfigVo1.shootSpeedX;
         _loc2_ = _loc2_.multiply(_loc1_);
         skillConfigVo.shootSpeedX = Math.abs(_loc2_.x);
         skillConfigVo.shootSpeedY = _loc2_.y;
      }
   }
}

