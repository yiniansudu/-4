package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3626 extends MonsterEntity
   {
      
      private var _nowDir:int;
      
      private var _hasTrans:Boolean;
      
      public function E3626()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         if(Enabled == false)
         {
            return;
         }
         if(deleted || isDie)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         super.toAttack(param1);
         if(param1 == 72)
         {
            if(this.body)
            {
               this.body.position.setxy(this.body.position.x,400);
            }
         }
         else if(param1 == 73)
         {
            if(this.body)
            {
               this.body.position.setxy(this.body.position.x,485);
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function get isHurting() : Boolean
      {
         return false;
      }
      
      override protected function hide(param1:Number) : void
      {
         super.hide(1);
      }
      
      override protected function onDieAfterVel() : void
      {
      }
   }
}

