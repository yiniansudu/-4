package viewers.entitys.man.sw
{
   import modules.skywars.SWManEntity;
   
   public class E3535 extends SWManEntity
   {
      
      public function E3535()
      {
         super();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 41)
         {
            goToDie();
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

