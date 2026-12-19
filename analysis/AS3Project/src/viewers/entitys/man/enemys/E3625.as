package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3625 extends MonsterEntity
   {
      
      private var _hasTrans:Boolean;
      
      public function E3625()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_actionState == 71)
         {
            if(_nowAnimation.currentFrame >= 40 && _hasTrans == false)
            {
               this.transPos();
            }
         }
      }
      
      private function transPos() : void
      {
         var _loc2_:Vector2D = null;
         this._hasTrans = true;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = new Vector2D(this.position.x + direction * -50,this.position.y);
            if(_loc1_)
            {
               _loc2_ = _loc1_.position.clone();
               _loc2_.x += direction * -50;
            }
            if(_loc2_.x < 100)
            {
               _loc2_.x = 100;
            }
            else if(_loc2_.x > this.screenRange.x + this.screenRange.width - 100)
            {
               _loc2_.x = this.screenRange.x + this.screenRange.width - 100;
            }
            this._body.position.x = _loc2_.x;
         }
      }
      
      override protected function skill1() : void
      {
         this._hasTrans = false;
         super.skill1();
      }
   }
}

