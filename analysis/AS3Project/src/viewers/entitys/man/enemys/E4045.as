package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4045 extends MonsterEntity
   {
      
      public function E4045()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         GameFrame.juggler.delayCall(tttt,10000);
      }
      
      private function tttt() : void
      {
         toAttack(72);
         goToDie();
         this.display.visible = false;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

