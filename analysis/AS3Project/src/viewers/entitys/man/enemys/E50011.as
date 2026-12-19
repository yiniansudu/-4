package viewers.entitys.man.enemys
{
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E50011 extends MonsterEntity
   {
      
      public function E50011()
      {
         super();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity(param1);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
      }
   }
}

