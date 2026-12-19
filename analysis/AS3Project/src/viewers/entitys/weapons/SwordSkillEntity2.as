package viewers.entitys.weapons
{
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Polygon;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.entitys.man.SkillEntity;
   
   public class SwordSkillEntity2 extends SkillEntity
   {
      
      private var _isH:Boolean;
      
      public function SwordSkillEntity2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override public function handKey(param1:uint, param2:int) : void
      {
         super.handKey(param1,param2);
         if(param1 == 72)
         {
            toH();
         }
      }
      
      private function toH() : void
      {
         if(_isH)
         {
            return;
         }
         _isH = true;
         _effName = "effect1_2";
         _actionState = 0;
         idle();
         _walkX_accelerationMax += 40;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc3_:Rectangle = new Rectangle(param1.position.x,param1.position.y,param1.bounds.width,param1.bounds.height);
         var _loc2_:Body = new Body(BodyType.KINEMATIC,new Vec2(_loc3_.x,_loc3_.y));
         _loc2_.allowRotation = false;
         var _loc5_:Polygon = new Polygon(Polygon.box(_loc3_.width,_loc3_.height));
         _loc2_.shapes.add(_loc5_);
         _loc2_.cbTypes.add(CBTypes.floorCbType);
         var _loc4_:BodyUserData = new BodyUserData();
         _loc4_.group = "floor";
         _loc2_.userData.data = _loc4_;
         _loc5_.filter.collisionGroup = 256;
         _loc5_.filter.collisionMask = 1 | 2;
         _loc5_.material = Material.sand();
         _loc2_.space = Physics.Ins.space;
         param1.space.bodies.remove(param1);
         super.setPhysicsBody(_loc2_);
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         super.onShootByVel(param1);
         _material.dynamicFriction = _material.staticFriction = 120;
      }
      
      override public function toWalk() : void
      {
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         super.handOnFloor(param1);
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         destory();
         BattleModelManager.getIns().removeEntityByUid(Id,false);
      }
      
      override public function toIdle() : void
      {
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override public function updateDisplay() : void
      {
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
      }
   }
}

