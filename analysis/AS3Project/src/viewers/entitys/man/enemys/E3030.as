package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3030 extends MonsterEntity
   {
      
      public function E3030()
      {
         super();
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc3_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
         }
         var _loc1_:Vector2D = this.position.subtract(_loc3_);
         skillConfigVo.shootSpeedX = Math.abs(_loc1_.x) / (skillConfigVo.shootTime / 1000) / 3;
         super.onBeginSkil();
      }
   }
}

