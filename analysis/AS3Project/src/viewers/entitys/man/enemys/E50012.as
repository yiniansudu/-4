package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import viewers.entitys.man.MonsterEntity;
   
   public class E50012 extends MonsterEntity
   {
      
      public function E50012()
      {
         super();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 41)
         {
            BattleModelManager.getIns().removeEntityByUid(this.Id,true);
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

