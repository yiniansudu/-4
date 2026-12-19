package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E90085 extends MonsterEntity
   {
      
      public function E90085()
      {
         super();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         GameFrame.juggler.delayCall(onDrop,792);
      }
      
      private function onDrop() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         var _loc2_:Vector2D = this.position;
         var _loc1_:PlayerEntity = this.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
            _loc2_.y -= 130;
         }
         this.bodyPosition.x = _loc2_.x;
      }
   }
}

