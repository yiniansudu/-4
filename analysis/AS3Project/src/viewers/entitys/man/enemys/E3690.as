package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3690 extends MonsterEntity
   {
      
      private var _isdieSkill:Boolean;
      
      public function E3690()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(isDie)
         {
            if(_checkShootFrame != -1)
            {
               if(skillConfigVo && _nowAnimation)
               {
                  if(getNowAnimationcurrentFrame() >= _checkShootFrame)
                  {
                     _checkShootFrame = -1;
                     onAttShootCheckFrame();
                  }
               }
               else
               {
                  _checkShootFrame = -1;
               }
            }
            else if(_isdieSkill)
            {
               super.toDie();
               if(this.display)
               {
                  this.display.visible = false;
               }
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         if(_isdieSkill)
         {
            super.toDie();
            if(this.display)
            {
               this.display.visible = false;
            }
         }
      }
      
      override public function toDie() : void
      {
         _isdieSkill = true;
         this.idle();
         this.toSkill(101);
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override public function toAttack(param1:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         super.toAttack(param1);
      }
      
      public function startToDie() : void
      {
      }
   }
}

