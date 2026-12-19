package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3400 extends MonsterEntity
   {
      
      private var _attack1_1:SkillEntity;
      
      private var _sk3:Boolean;
      
      public function E3400()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         _sk3 = false;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:PlayerEntity = null;
         super.advanceTime(param1);
         if(_actionState == 41)
         {
            if(_nowAnimation.currentFrame >= 23 && _sk3 == false)
            {
               _sk3 = true;
               _loc3_ = this.bodyPosition.x;
               _loc2_ = this.bodyPosition.y - 1;
               _loc4_ = this.userVo.getHatredEntity();
               if(_loc4_)
               {
                  _loc3_ = _loc4_.position.x - _loc4_.direction * 50;
                  _loc2_ = _loc4_.position.y - 60;
                  if(_loc3_ < this.screenRange.x + 50)
                  {
                     _loc3_ = this.screenRange.x + 50;
                  }
                  else if(_loc3_ > this.screenRange.x + this.screenRange.width - 50)
                  {
                     _loc3_ = this.screenRange.x + this.screenRange.width - 50;
                  }
               }
               this.userVo.getHatredEntity();
               this.bodyPosition.setxy(_loc3_,_loc2_);
               updateManDir(_loc4_);
            }
         }
      }
      
      protected function updateManDir(param1:PlayerEntity) : void
      {
         var _loc2_:int = 1;
         if(param1)
         {
            if(param1.position.x < this.bodyPosition.x)
            {
               _loc2_ = -1;
            }
            this.updateDirection(_loc2_);
         }
      }
   }
}

