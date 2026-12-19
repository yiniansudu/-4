package viewers.entitys.man.enemys
{
   public class E400201 extends EDelayDie
   {
      
      public function E400201()
      {
         super();
      }
      
      override protected function addHurtEffect(param1:int = -60) : void
      {
         param1 = -30;
         super.addHurtEffect(param1);
      }
   }
}

