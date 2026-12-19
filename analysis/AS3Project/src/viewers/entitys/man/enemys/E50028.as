package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E50028 extends MonsterEntity
   {
      
      public function E50028()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.display && this.display.alpha != 0.8)
         {
            this.display.alpha = 0.8;
         }
      }
   }
}

