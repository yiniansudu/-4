package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3541 extends MonsterEntity
   {
      
      private var _shootSpeed:Number;
      
      public function E3541()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         var _loc4_:PlayerEntity = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Vector2D = null;
         super.toAttack(param1);
         if(skillConfigVo)
         {
            if(isNaN(_shootSpeed))
            {
               _shootSpeed = skillConfigVo.shootSpeedX;
            }
            _loc4_ = getHatredEntity();
            if(_loc4_)
            {
               _loc2_ = _loc4_.position.clone();
               _loc2_.y -= 20;
               _loc3_ = _loc2_.subtract(new Vector2D(this.position.x + this.direction * skillConfigVo.x,this.position.y + skillConfigVo.y));
               _loc3_.normalize();
               _loc3_ = _loc3_.multiply(_shootSpeed);
               skillConfigVo.shootSpeedX = Math.abs(_loc3_.x);
               skillConfigVo.shootSpeedY = _loc3_.y;
            }
         }
      }
   }
}

