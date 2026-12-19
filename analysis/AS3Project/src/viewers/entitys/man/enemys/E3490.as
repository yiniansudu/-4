package viewers.entitys.man.enemys
{
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3490 extends MonsterEntity
   {
      
      public function E3490()
      {
         super();
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override public function setDirection(param1:int) : void
      {
         param1 = 1;
         super.setDirection(param1);
      }
      
      override public function updateDirection(param1:int) : void
      {
         param1 = 1;
         super.updateDirection(param1);
      }
   }
}

