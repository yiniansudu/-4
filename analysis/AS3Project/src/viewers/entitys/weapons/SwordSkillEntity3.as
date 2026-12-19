package viewers.entitys.weapons
{
   import flash.geom.Rectangle;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.callbacks.CbEvent;
   import nape.callbacks.CbType;
   import nape.callbacks.InteractionCallback;
   import nape.callbacks.InteractionListener;
   import nape.callbacks.InteractionType;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Polygon;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.entitys.man.SkillEntity;
   
   public class SwordSkillEntity3 extends SkillEntity
   {
      
      private var arrow:Body;
      
      private var _listen:InteractionListener;
      
      private var _isH:Boolean;
      
      public function SwordSkillEntity3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(arrow && body)
         {
            arrow.position = new Vec2(this.body.position.x + direction * 100,this.body.position.y);
         }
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
         _walkX_accelerationMax += 40;
         _effName = "effect1_2";
         _actionState = 0;
         idle();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc4_:Rectangle = new Rectangle(param1.position.x,param1.position.y,param1.bounds.width,param1.bounds.height);
         var _loc3_:Body = new Body(BodyType.KINEMATIC,new Vec2(_loc4_.x,_loc4_.y));
         _loc3_.allowRotation = false;
         var _loc6_:Polygon = new Polygon(Polygon.box(_loc4_.width,_loc4_.height));
         _loc3_.shapes.add(_loc6_);
         _loc3_.cbTypes.add(CBTypes.floorCbType);
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.group = "floor";
         _loc3_.userData.data = _loc5_;
         _loc6_.filter.collisionGroup = 256;
         _loc6_.filter.collisionMask = 1 | 2;
         _loc6_.material = Material.sand();
         _loc3_.space = Physics.Ins.space;
         param1.space.bodies.remove(param1);
         super.setPhysicsBody(_loc3_);
         arrow = Physics.Ins.createCircle2(new Rectangle(_loc4_.x,_loc4_.y,50,50),new Vec2());
         arrow.cbTypes.add(CBTypes.other1);
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.group = GroupType.OTHER;
         arrow.userData.data = _loc2_;
         arrow.shapes.at(0).filter.collisionGroup = 131072;
         arrow.shapes.at(0).filter.collisionMask = 1024;
         arrow.gravMass = 0;
         _listen = new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,CBTypes.other1,CbType.ANY_BODY,devLocal_onHit);
         Physics.Ins.space.listeners.add(_listen);
      }
      
      private function devLocal_onHit(param1:InteractionCallback) : void
      {
         updateDirection(this.direction * -1);
         _body.velocity.x *= -1;
         onShootByVel(_body.velocity);
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         super.onShootByVel(param1);
         _material.dynamicFriction = _material.staticFriction = 120;
      }
      
      override public function destory() : void
      {
         super.destory();
         if(arrow)
         {
            Physics.Ins.space.bodies.remove(arrow);
            arrow = null;
            if(_listen)
            {
               Physics.Ins.space.listeners.remove(_listen);
               _listen = null;
            }
         }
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

