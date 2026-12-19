package viewers.entitys.man.enemys
{
   import models.managers.BuffModelManager;
   
   public class E3631 extends E3063
   {
      
      public function E3631()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         BuffModelManager.getIns().createBuff([19003101],[],1,this.userVo);
      }
   }
}

