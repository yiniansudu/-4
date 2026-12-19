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
   import viewers.container.BattleMap;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class FaLuoSkillEntity extends SkillEntity
   {
      
      private var _entity:RoleEntity;
      
      public function FaLuoSkillEntity(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         var _loc3_:Rectangle = new Rectangle(param1.position.x + param1.bounds.width / 2 * this.direction,param1.position.y,param1.bounds.width,param1.bounds.height);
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
      
      override public function setdir(param1:int) : void
      {
         super.setdir(param1);
         this._direction = param1;
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         param1.x = 0;
         super.onShootByVel(param1);
      }
      
      override public function toWalk() : void
      {
      }
      
      override public function handEndOnFloor(param1:InteractionCallback) : void
      {
         super.handEndOnFloor(param1);
         if(param1.int1.castBody.userData.data.entity)
         {
            if(!RoleEntity(param1.int1.castBody.userData.data.entity).notNormalVel)
            {
               RoleEntity(param1.int1.castBody.userData.data.entity).additionalWinVelocity.setxy(0,0);
            }
         }
      }
      
      override protected function standInFloor(param1:Body, param2:Body) : void
      {
         super.standInFloor(param1,param2);
         if(param2.userData.data.entity)
         {
            if(!RoleEntity(param2.userData.data.entity).notNormalVel)
            {
               _entity = RoleEntity(param2.userData.data.entity);
               RoleEntity(param2.userData.data.entity).additionalWinVelocity.setxy(this.skillConfigVo.shootSpeedX * this.direction,0);
            }
         }
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         destory();
         BattleModelManager.getIns().removeEntityByUid(Id,false);
         if(_entity)
         {
            _entity.additionalWinVelocity.setxy(0,0);
            _entity = null;
         }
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
      }
   }
}

