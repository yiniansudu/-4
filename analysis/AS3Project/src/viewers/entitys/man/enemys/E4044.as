package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   
   public class E4044 extends MonsterEntity
   {
      
      public function E4044()
      {
         super();
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
   }
}

