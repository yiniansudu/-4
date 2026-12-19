package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3133 extends MonsterEntity
   {
      
      public function E3133()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(toAttack,10000,71);
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity(param1);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            goToDie();
            this.display.visible = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

