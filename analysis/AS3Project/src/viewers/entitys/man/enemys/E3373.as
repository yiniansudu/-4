package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.model.ObjectVO;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import models.constants.GroupType;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.MassMode;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3373 extends MonsterEntity
   {
      
      private var wall1:Body;
      
      private var _ing:Boolean;
      
      private var _start:Boolean;
      
      private var speed:Number;
      
      private var _targetPos:Vector2D;
      
      private var _skill4Awake2:Boolean;
      
      public function E3373()
      {
         super();
      }
      
      public function isOnGround() : Boolean
      {
         if(onGround)
         {
            _ing = true;
         }
         return _ing;
      }
      
      override public function canCollide() : Boolean
      {
         if(_start == false)
         {
            return false;
         }
         return super.canCollide();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         this.properties = new ObjectVO();
         this.properties.properties = new Dictionary();
         wall1 = BattleMap.Ins.map.createItem(new Rectangle(this.position.x,this.position.y - 20,40,280),GroupType.WALL2,BodyType.KINEMATIC);
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.group = GroupType.WALL2;
         wall1.userData.data = _loc2_;
         _loc2_.entity = this;
         wall1.mass = 0.1;
         wall1.massMode = MassMode.FIXED;
         wall1.shapes.at(0).filter.collisionMask = 0x0800 | 0x0100 | 0x0400;
         speed = this.userVo.walkSpeed * this.direction;
         if(!_start)
         {
            param1.gravMass = 20;
            this.display.visible = false;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:Number = NaN;
         if(deleted || isDie)
         {
            return;
         }
         if(onGround)
         {
            if(!_start)
            {
               body.gravMass = _gravity;
               _start = true;
               setVelocity(speed,0);
               this.display.visible = true;
               wall1.shapes.at(0).filter.collisionMask = -1;
               GameFrame.juggler.delayCall(goToDie,15000);
            }
         }
         if(wall1)
         {
            wall1.position.setxy(this.bodyPosition.x,this.bodyPosition.y - 100);
         }
         if(_start)
         {
            if(deleted == false && isOnGround() && isDie == false && body)
            {
               _loc4_ = new Vector2D(bodyPosition.x,bodyPosition.y);
               _loc4_.y = 0;
               _loc2_ = _targetPos.subtract(_loc4_);
               _loc2_.normalize();
               _loc3_ = _loc4_.dist(_targetPos);
               if(_loc3_ < this.userVo.walkSpeed)
               {
                  this.keyboard.reset();
                  this.keyControl.reset();
               }
            }
         }
         super.advanceTime(param1);
      }
      
      override public function destory() : void
      {
         if(wall1 && wall1.space)
         {
            wall1.space.bodies.remove(wall1);
            wall1 = null;
         }
         super.destory();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
         if(_skill4Awake2 && this.dieSkillConfigVo && this.dieSkillConfigVo.id == param1.id)
         {
            addSKillEntity(param1.assetLink[0],param1,this.position,false,this.userVo.campId);
         }
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.y = 0;
         if(this.direction == 1)
         {
            if(param1.x > 0)
            {
               param1.x = 0;
            }
         }
         else if(this.direction == -1)
         {
            if(param1.x < 0)
            {
               param1.x = 0;
            }
         }
         super.onHurtVelocity(param1);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         if(param1.group2 > 0)
         {
            this.goToDie();
            return;
         }
         super.handAnyCollided(param1,param2);
      }
      
      public function setEndPos(param1:Vector2D) : void
      {
         this._targetPos = param1;
      }
      
      public function setAwake2(param1:Boolean) : void
      {
         this._skill4Awake2 = param1;
      }
   }
}

