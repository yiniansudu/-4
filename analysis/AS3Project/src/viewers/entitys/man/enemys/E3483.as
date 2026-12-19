package viewers.entitys.man.enemys
{
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3483 extends MonsterEntity
   {
      
      public function E3483()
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
   }
}

