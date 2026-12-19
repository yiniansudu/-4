package viewers.entitys.man.enemys
{
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import utils.Physics;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3410 extends MonsterEntity
   {
      
      private var _bod:Body;
      
      public function E3410()
      {
         super();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_body && _bod)
         {
            _bod.position.setxy(_body.position.x,_body.position.y);
         }
         super.advanceTime(param1);
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         var _loc3_:BodyUserData = new BodyUserData();
         _loc3_.entity = null;
         _loc3_.group = "wall";
         var _loc2_:Rectangle = new Rectangle(this.position.x,this.position.y,46,300);
         _bod = Physics.Ins.createBox(_loc2_);
         _bod.userData.data = _loc3_;
         _bod.gravMass = 0;
         _bod.shapes.at(0).filter.collisionGroup = 131072;
         _bod.shapes.at(0).filter.collisionMask = 131072;
         _bod.shapes.at(0).material.dynamicFriction = 0;
         _bod.shapes.at(0).material.staticFriction = 0;
         _bod.shapes.at(0).material.elasticity = 1;
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.x = param1.y = 0;
         super.onHurtVelocity(param1);
      }
      
      override public function destory() : void
      {
         if(_bod && _bod.space)
         {
            _bod.space.bodies.remove(_bod);
         }
         _bod = null;
         super.destory();
      }
   }
}

