package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3354 extends MonsterEntity
   {
      
      public function E3354()
      {
         super();
      }
      
      override protected function buildIdle() : void
      {
         if(deleted)
         {
            return;
         }
         _actionState = 42;
         updateAnimation();
         if(_nowAnimation)
         {
            _nowAnimation.loop = false;
         }
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,10000);
      }
      
      override public function canCollide() : Boolean
      {
         if(_actionState == 42)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 42)
         {
            _actionState = 0;
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function idle() : void
      {
         if(_actionState == 42)
         {
            return;
         }
         super.idle();
      }
   }
}

