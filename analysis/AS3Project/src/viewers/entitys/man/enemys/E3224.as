package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3224 extends MonsterEntity
   {
      
      private var _eff3:Boolean;
      
      public function E3224()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 10)
            {
               addeff3();
            }
         }
      }
      
      private function addeff3() : void
      {
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc2_:Vector2D = this.position;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_.x = _loc1_.position.x;
         }
         this.bodyPosition.x = _loc2_.x;
      }
      
      override protected function skill3() : void
      {
         _eff3 = false;
         super.skill3();
      }
   }
}

