package modules.skywars
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SWSKillEntity extends PlayerEntity implements IAnimatable
   {
      
      private var _effLink:String;
      
      private var _acName:String;
      
      private var _skill:SkillConfigVO;
      
      private var devLocal__shootTotalTime:Number = -100;
      
      private var _collider:Rectangle = new Rectangle();
      
      private var _stayTime:int;
      
      private var _oldp:Vector2D;
      
      private var _isCollided:Boolean;
      
      protected var _colliders:Vector.<BodyUserData> = new Vector.<BodyUserData>();
      
      protected var _nowFrame:int = 0;
      
      protected var _followAcState:String;
      
      protected var _startFrame:int;
      
      protected var _parentState:String;
      
      protected var _enabled:Boolean;
      
      private var pos:Vector2D;
      
      private var manres:*;
      
      protected var rigidbody:RigidBody;
      
      private var _directionV:Vector2D;
      
      private var loopMode:int = 1;
      
      private var _shootTime:Number = 0;
      
      private var _tags:Vector.<String>;
      
      private var _campid:int;
      
      public var collionGroup:int;
      
      public var collionMask:int;
      
      public var hitWallbounce:Boolean = true;
      
      public var controlScript:Class;
      
      public var damageScript:Class;
      
      private var _control:SkillControl;
      
      private var testp:Vector2D;
      
      private var toTarget:ManEntity;
      
      private var _ingameobject:Array = [];
      
      public function SWSKillEntity(param1:Entity, param2:String, param3:SkillConfigVO, param4:*, param5:Vector2D, param6:Vector2D, param7:Vector.<String>, param8:int, param9:ManEntity)
      {
         super();
         this.toTarget = param9;
         this._campid = param8;
         this.manres = param4;
         this.pos = param5;
         this._parent = param1;
         this._skill = param3;
         this._effLink = param2;
         this._directionV = param6;
         this._tags = param7;
         if(param1)
         {
            this._userVo = param1.userVo;
         }
         if(_parent)
         {
            setAssets(this._parent.assetDict);
         }
      }
      
      override protected function buildIdle() : void
      {
      }
      
      public function start(param1:Number = NaN) : void
      {
         GameFrame.juggler.add(this);
         if(isNaN(param1))
         {
            if(this._skill.shootFrame > 0)
            {
               GameFrame.juggler.delayCall(start1,this._skill.shootFrame * 33);
            }
            else
            {
               start1();
            }
         }
         else
         {
            GameFrame.juggler.delayCall(start1,param1);
         }
      }
      
      protected function start1() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:Vector2D = null;
         if(toTarget)
         {
            _directionV = toTarget.position.subtract(this.pos);
         }
         this.pos = this.pos.clone();
         this.pos.x += skillConfigVo.x;
         this.pos.y += skillConfigVo.y;
         this.position = this.pos.clone();
         GotoPlay(this._effLink);
         rigidbody = new RigidBody("dy",pos);
         rigidbody.once = 1;
         if(skillConfigVo.circleSize == 0)
         {
            skillConfigVo.circleSize = 20;
         }
         rigidbody.addBoxCollider(0,0,skillConfigVo.circleSize,skillConfigVo.circleSize);
         rigidbody.collisionGroup = 0;
         rigidbody.collisionMask = collionMask;
         rigidbody.setSensor(true,collionGroup,collionMask);
         if(skillConfigVo.gravity == 1)
         {
         }
         rigidbody.gravMass = skillConfigVo.gravity;
         if(controlScript)
         {
            _control = new controlScript(this,this._effLink,this.skillConfigVo,this.manres,this.pos,this._directionV,loopMode,rigidbody);
         }
         if(skillConfigVo.shootSpeedX != 0)
         {
            _loc2_ = skillConfigVo.shootSpeedX * Math.cos(this._directionV.angle);
            _loc3_ = skillConfigVo.shootSpeedX * Math.sin(this._directionV.angle);
            _loc1_ = new Vector2D(_loc2_,_loc3_);
            rigidbody.Velocity = _loc1_;
            this.display.rotation = this._directionV.angle2;
         }
         rigidbody.Awake();
         rigidbody.body.userData.data.gameObject = this;
      }
      
      private function getDamage() : Object
      {
         return 1;
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         return _skill;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(this.deleted)
         {
            return;
         }
         if(_control)
         {
            _control.doInAdvance(param1);
         }
         if(rigidbody)
         {
            if(!testp)
            {
               testp = rigidbody.position.clone();
            }
            rigidbody.doInAdvance(param1);
            _position.x = display.x = rigidbody.position.x;
            _position.y = display.y = rigidbody.position.y;
            updateUserVoXY();
         }
         _loc2_ = 0;
         while(_loc2_ < _ingameobject.length)
         {
            if(_ingameobject[_loc2_] is SWSKillEntity)
            {
               if(_control)
               {
                  _control.Oncollide();
               }
               else if(_parent)
               {
                  _parent.destory();
               }
            }
            else if(this.deleted == false && _ingameobject[_loc2_] && _ingameobject[_loc2_].deleted == false && getCollidedWidth(_ingameobject[_loc2_]))
            {
               if(_ingameobject[_loc2_] is SWSKillEntity)
               {
                  if(_control)
                  {
                     _control.Oncollide();
                  }
                  else if(_parent)
                  {
                     _parent.destory();
                  }
               }
               else
               {
                  _ingameobject[_loc2_].collided(this,_ingameobject[_loc2_]);
               }
            }
            _loc2_++;
         }
      }
      
      override public function getIsAttacking() : Boolean
      {
         return true;
      }
      
      override protected function hitTest(param1:ICollide) : Boolean
      {
         var _loc2_:int = this._ingameobject.indexOf(param1);
         if(_loc2_ > -1)
         {
            return true;
         }
         return false;
      }
      
      public function destroy() : void
      {
         GameFrame.juggler.remove(this);
         if(rigidbody)
         {
            rigidbody.Destroy();
            rigidbody = null;
         }
         super.destory();
      }
      
      override public function getAnimationCurrentFrame() : int
      {
         return 1;
      }
      
      public function OnSensorEnter2(param1:Object, param2:Object) : void
      {
      }
      
      public function OnSensorEnter(param1:BodyUserData) : void
      {
         if(param1.gameObject)
         {
            _ingameobject.push(param1.gameObject);
            if(_control)
            {
               _control.Oncollide();
            }
            else if(_parent)
            {
               _parent.destory();
            }
         }
      }
      
      public function OnSensorExit(param1:BodyUserData) : void
      {
         var _loc2_:int = _ingameobject.indexOf(param1.gameObject);
         if(_loc2_ > -1)
         {
            _ingameobject.splice(_loc2_,1);
         }
      }
      
      public function addSkillParent(param1:SkillEntity) : void
      {
         _parent = param1;
      }
   }
}

