package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3390 extends MonsterEntity
   {
      
      public function E3390()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,15000);
      }
      
      override public function goToDie() : void
      {
         super.goToDie();
         this.display.visible = false;
      }
   }
}

