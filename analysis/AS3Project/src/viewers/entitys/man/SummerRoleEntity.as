package viewers.entitys.man
{
   import com.game.utils.Vector2D;
   import com.ywxgame.models.manager.EventManager;
   import dragonBones.Bone;
   import flash.display.Sprite;
   import flash.utils.Dictionary;
   import models.vo.BodyUserData;
   import modules.skywars.RigidBody;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.shape.Circle;
   import utils.Physics;
   import viewers.entitys.prefabs.others.SummerItemEntity;
   
   public class SummerRoleEntity extends RoleEntity
   {
      
      private var rigid:RigidBody;
      
      private var p:Vector2D;
      
      private var bone:Bone;
      
      private var currColor:int;
      
      private var time_on_catch:int;
      
      private var wq:Bone;
      
      private var wq1:Bone;
      
      private var _startJumpPos:Vec2;
      
      private var jumpVel:Vec2 = new Vec2();
      
      private var cfg:Object;
      
      private var hurtStandBone:Bone;
      
      private var _hurtStandTime:Number;
      
      public function SummerRoleEntity()
      {
         super();
      }
      
      override public function get canAttack() : Boolean
      {
         return false;
      }
      
      public function get collisionSize() : Number
      {
         return cfg.collisionSize || 30;
      }
      
      public function get jumpSpeed() : Number
      {
         return cfg.jumpSpeed;
      }
      
      public function getScale(param1:Number) : Number
      {
         var _loc4_:Array = cfg.scaleRange;
         var _loc3_:Number = Number(_loc4_[0]);
         var _loc2_:Number = Number(_loc4_[1]);
         var _loc5_:Number = Number(_loc4_[2]);
         var _loc6_:Number = Number(_loc4_[3]);
         return _loc3_ + (param1 - _loc5_) / (_loc6_ - _loc5_) * (_loc2_ - _loc3_);
      }
      
      public function setParam(param1:Object) : void
      {
         this.cfg = param1;
      }
      
      override protected function getWingTexture(param1:int, param2:Sprite) : void
      {
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         p = new Vector2D(this.position.x,this.position.y);
         rigid = new RigidBody("kc",p);
         rigid.addCircleCollider(this.collisionSize,0,0);
         rigid.setSensor(true,1,-1);
         rigid.Awake();
         var _loc1_:BodyUserData = rigid.body.userData.data;
         _loc1_.gameObject = this;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override public function setAssets(param1:Dictionary) : void
      {
         super.setAssets(param1);
         if(_armature)
         {
            this.playAni(3,true);
            hurtStandBone = _armature.getBone("hurtStand");
            showHurtStandBone(false);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(!rigid)
         {
         }
         if(this._body.gravMass != 0)
         {
            this._body.gravMass = 0;
         }
         checkScale();
         if(_hurtStandTime > 0)
         {
            _hurtStandTime -= param1;
            if(_hurtStandTime <= 0)
            {
               showHurtStandBone(false);
            }
         }
      }
      
      private function showHurtStandBone(param1:Boolean) : void
      {
         if(hurtStandBone)
         {
            hurtStandBone.visible = false;
         }
      }
      
      private function checkScale() : void
      {
         var _loc2_:Circle = null;
         var _loc1_:Number = getScale(this.bodyPosition.y);
         this.display.scaleX = this.display.scaleY = _loc1_;
         if(rigid)
         {
            p.x = this.position.x;
            p.y = this.position.y;
            rigid.position = p;
            _loc2_ = rigid.body.shapes.at(0) as Circle;
            _loc1_ = _loc1_ * collisionSize / _loc2_.radius;
            _loc2_.scale(_loc1_,_loc1_);
         }
      }
      
      public function ToCatch(param1:SummerItemEntity) : void
      {
      }
      
      private function showTip(param1:String) : void
      {
         EventManager.emit(param1);
      }
      
      override public function getMoveType() : int
      {
         return 2;
      }
      
      override protected function onWalkLeftDown(param1:Vec2) : void
      {
         super.onWalkLeftDown(param1);
         param1.x = 0;
      }
      
      override public function updateDirection(param1:int) : void
      {
         super.updateDirection(1);
      }
      
      override protected function onWalkUPDown(param1:Vec2) : void
      {
         param1.y = 0;
         if(_hurtStandTime > 0)
         {
            return;
         }
         if(keyControl.directionUB != 0)
         {
            _moveKeyPressed = true;
            param1.y = 0.03333333333333333 / Physics.Ins.deltaTime * getUpSpeed() * keyControl.directionUB;
         }
      }
      
      private function getUpSpeed() : int
      {
         return cfg.upSpeed || 100;
      }
      
      override public function handKey(param1:uint, param2:int) : void
      {
         if(param2 == 1)
         {
            keyboard.handleKeyDown(param1);
            keyControl.add(param1);
         }
         else
         {
            keyboard.handleKeyUp(param1);
            keyControl.remove(param1);
            onKeyUp(param1);
         }
         var _loc3_:int = 0;
         if(userVo)
         {
            _loc3_ = userVo.keyBoard.getKeyCodeByAction(6);
         }
         if(_loc3_ == 0)
         {
            _loc3_ = 75;
         }
         if(param2 == 1 && param1 == _loc3_ && _isJump == false)
         {
            if(canJump)
            {
               gotoJump();
            }
         }
      }
      
      override protected function onKeyDown(param1:uint) : void
      {
         super.onKeyDown(param1);
      }
      
      override public function get canJump() : Boolean
      {
         if(_isJump)
         {
            return false;
         }
         if(_hurtStandTime > 0)
         {
            return false;
         }
         return super.canJump;
      }
      
      override protected function gotoJump() : void
      {
         if(!canJump)
         {
            return;
         }
         this._body.velocity.setxy(0,0);
         jump();
         _startJumpPos = this.bodyPosition.copy();
         _isJump = true;
         jumpVel.y = -jumpSpeed / 30;
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(_isJump)
         {
            this._body.velocity.setxy(0,0);
            jumpVel.y += 0.3266666666666667;
            if(jumpVel.y + this.body.position.y > _startJumpPos.y)
            {
               jumpVel.y = _startJumpPos.y - this.body.position.y;
               _isJump = false;
               toIdle();
            }
            this._body.position.y += jumpVel.y;
            return;
         }
         super.updateBodyVelocity(param1);
      }
      
      override protected function onHurt() : void
      {
         super.onHurt();
      }
      
      override protected function hurt() : void
      {
      }
      
      public function OnHurtStand(param1:Object) : void
      {
         showHurtStandBone(true);
         if(param1.hurtStandTime > 0)
         {
            _hurtStandTime = param1.hurtStandTime;
         }
      }
      
      public function OnHurtStand2_4(param1:Number) : void
      {
         _hurtStandTime = param1;
      }
      
      override protected function idle() : void
      {
         super.idle();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(_actionState == 2 || _actionState == 6 || _actionState == 1)
         {
         }
         if(_hurtStandTime > 0)
         {
            return;
         }
         super.updateAnimation(param1);
      }
   }
}

