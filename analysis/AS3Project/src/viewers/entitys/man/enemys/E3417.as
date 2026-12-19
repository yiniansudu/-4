package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import viewers.entitys.man.PlayerEntity;
   
   public class E3417 extends E3415
   {
      
      private var _eff1:Boolean;
      
      public function E3417()
      {
         super();
      }
      
      override protected function resetDir(param1:int) : void
      {
      }
      
      override protected function skill1() : void
      {
         _eff1 = false;
         super.skill1();
      }
      
      override protected function setEff2Endpos() : void
      {
         this._eff2EndPos = new Vector2D(320,205);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(currentActionState == 71)
         {
            if(nowAnimation && nowAnimation.currentFrame >= 20)
            {
               reSetPos();
            }
         }
         super.advanceTime(param1);
      }
      
      private function reSetPos() : void
      {
         if(_eff1)
         {
            return;
         }
         _eff1 = true;
         var _loc2_:Vector2D = this.position.clone();
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
            if(body)
            {
               this.bodyPosition.x = _loc2_.x;
            }
         }
      }
      
      override protected function setPosAfterEff1() : void
      {
      }
   }
}

