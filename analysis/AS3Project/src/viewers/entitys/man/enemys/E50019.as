package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E50019 extends MonsterEntity
   {
      
      public function E50019()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,10000);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 41)
         {
            this.display.visible = false;
            goToDie();
         }
         super.onAnimationPlayComplete();
      }
   }
}

