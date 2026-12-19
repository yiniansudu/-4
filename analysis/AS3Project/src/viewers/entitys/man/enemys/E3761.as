package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3761 extends MonsterEntity
   {
      
      public function E3761()
      {
         super();
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = -1;
         super.updateDirection(param1);
      }
   }
}

