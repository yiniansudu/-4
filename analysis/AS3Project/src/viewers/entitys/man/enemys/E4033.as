package viewers.entitys.man.enemys
{
   import models.vo.AttackInfoVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4033 extends MonsterEntity
   {
      
      public function E4033()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         if(param1)
         {
            param1.shapes.at(0).filter.collisionMask = 0x2000 | 0x080000;
            param1.shapes.at(1).filter.collisionMask = 0x2000 | 0x080000;
         }
      }
      
      override protected function onSetAttackInfo(param1:AttackInfoVO) : void
      {
         super.onSetAttackInfo(param1);
      }
      
      override protected function onSetBleedBarY() : void
      {
         super.onSetBleedBarY();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override public function changeFly(param1:int, param2:Number) : void
      {
      }
   }
}

