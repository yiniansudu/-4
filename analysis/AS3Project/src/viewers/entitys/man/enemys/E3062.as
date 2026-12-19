package viewers.entitys.man.enemys
{
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3062 extends MonsterEntity
   {
      
      public function E3062()
      {
         super();
      }
      
      override public function setToDie() : void
      {
         if(_isDie)
         {
            return;
         }
         _isDie = true;
         _moving = false;
         keyboard.reset();
         keyControl.reset();
         if(_AI)
         {
            _AI.destroy();
            _AI = null;
         }
         die();
         ApplicationFacade.getInstance().sendNotification("cmdStageClear");
         if(maxVelocity)
         {
            maxVelocity.setxy(0,maxVelocity.y);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState != 100)
         {
            super.onAnimationPlayComplete();
         }
      }
   }
}

