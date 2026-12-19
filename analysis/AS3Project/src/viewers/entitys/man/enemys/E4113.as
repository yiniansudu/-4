package viewers.entitys.man.enemys
{
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4113 extends MonsterEntity
   {
      
      public function E4113()
      {
         super();
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
   }
}

