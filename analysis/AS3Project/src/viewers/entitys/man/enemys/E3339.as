package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E3339 extends MonsterEntity
   {
      
      public function E3339()
      {
         super();
      }
      
      override public function setDirection(param1:int) : void
      {
         param1 = 1;
         super.setDirection(param1);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
   }
}

