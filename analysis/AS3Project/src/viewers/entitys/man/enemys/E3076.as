package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3076 extends MonsterEntity
   {
      
      private var _effect3_1:SkillEntity;
      
      public function E3076()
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
         if(_effect3_1 && _effect3_1.deleted == false)
         {
            this.bodyPosition.x = _effect3_1.position.x;
            updateDisplay();
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(_effect3_1)
         {
            _effect3_1.destory();
         }
         _effect3_1 = null;
         var _loc4_:SkillConfigVO = skillConfigVo;
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_.shootSpeedX = Math.abs(_loc1_.x) / (_loc4_.shootTime / 1000) / 3;
         _effect3_1 = addSKillEntity("effect3_1",_loc4_,this.position.clone(),false,this.userVo.campId);
         _effect3_1.body.shapes.at(0).filter.collisionGroup = 128;
      }
   }
}

