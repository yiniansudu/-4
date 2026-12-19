package viewers.entitys.man.enemys
{
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3325 extends MonsterEntity
   {
      
      public function E3325()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionMask = 0;
         param1.shapes.at(1).filter.collisionMask = 0;
         param1.gravMass = 0;
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override public function updateDisplay() : void
      {
      }
   }
}

