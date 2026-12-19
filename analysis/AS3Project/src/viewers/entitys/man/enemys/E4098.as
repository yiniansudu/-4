package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import modules.skywars.RigidBody;
   import nape.phys.Material;
   import utils.CBTypes;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4098 extends MonsterEntity
   {
      
      private var _effect5_1:SkillEntity;
      
      private var wall:Object;
      
      private var _leftWall:RigidBody;
      
      private var _rightWall:RigidBody;
      
      private var roleDmgRatio:Number;
      
      private var wallTime:int;
      
      private var currWallTime:int;
      
      private var skill5Obj:Object;
      
      private var buff_hp:Number;
      
      private var buff_hpMax:Number;
      
      public function E4098()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.wall = this.userVo.configVo.param2.wall;
            this.wallTime = this.wall.time;
            this.skill5Obj = this.userVo.configVo.param2.skill5;
         }
         else
         {
            this.wall = {"left":{
               "x":-200,
               "y":0,
               "w":10,
               "h":200,
               "vel":[0,-200],
               "moveTime":500
            }};
         }
         if(this.wallTime < 1)
         {
            wallTime = 1000;
         }
         this.buff_hpMax = skill5Obj.v1 * this.userVo.allhpMax;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(_leftWall)
         {
            if(_leftWall.body.userData.data.data.time > 0)
            {
               _leftWall.body.userData.data.data.time -= param1;
               if(_leftWall.body.userData.data.data.time <= 0)
               {
                  _leftWall.Velocity = Vector2D.zero;
               }
            }
         }
         if(_rightWall)
         {
            if(_rightWall.body.userData.data.data.time > 0)
            {
               _rightWall.body.userData.data.data.time -= param1;
               if(_rightWall.body.userData.data.data.time <= 0)
               {
                  _rightWall.Velocity = Vector2D.zero;
               }
            }
         }
         if(this.currWallTime > 0)
         {
            this.currWallTime -= param1;
            if(this.currWallTime <= 0)
            {
               this.removeWall();
            }
         }
         if(!this._effect5_1)
         {
         }
      }
      
      override protected function skill5() : void
      {
         super.skill5();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12,param13);
         if(param1 == "effect5_1")
         {
            this._effect5_1 = _loc14_;
            buff_hp = buff_hpMax;
         }
         return _loc14_;
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.getRoleDmgRatio();
         }
         if(this.buff_hp > 0)
         {
            this.buff_hp -= param1;
            if(this.buff_hp <= 0)
            {
               if(this._effect5_1)
               {
                  this._effect5_1.destory();
                  this._effect5_1 = null;
               }
               _loc4_ = Math.abs(this.buff_hp);
            }
         }
         return _loc4_;
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
      }
      
      private function getRoleDmgRatio() : Number
      {
         if(this._effect5_1)
         {
            if(!this._effect5_1.isDie && !this._effect5_1.deleted)
            {
               return skill5Obj.v2;
            }
            this._effect5_1 = null;
         }
         else
         {
            this.buff_hp = 0;
         }
         return 1;
      }
      
      private function buildWall(param1:*, param2:Boolean) : RigidBody
      {
         if(!param1)
         {
            return null;
         }
         var _loc5_:Vector2D = this.position.clone();
         _loc5_.x = _loc5_.x + param1.x;
         _loc5_.y += param1.y;
         _loc5_.y += param1.h / 2;
         var _loc3_:RigidBody = new RigidBody("kc",_loc5_);
         var _loc4_:Material = new Material(0,0,0);
         if(!param2)
         {
            _loc5_.y -= param1.h / 2;
            _loc3_.addBoxCollider(0,0,param1.w,param1.h,_loc4_);
         }
         else if(param1.x < 0)
         {
            _loc3_.addPolygon([new Point(-param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h)],_loc4_);
         }
         else if(param1.x > 0)
         {
            _loc3_.addPolygon([new Point(param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h / 2)],_loc4_);
         }
         _loc3_.addCbTypes(CBTypes.wall);
         _loc3_.Awake();
         _loc3_.body.userData.data.group = "wall";
         _loc3_.collisionGroup = 1024;
         _loc3_.body.userData.data.data = {
            "time":param1.moveTime,
            "campId":this.userVo.campId
         };
         _loc3_.Velocity = GameFrame.normalToBodyVelocity(param1.vel[0],param1.vel[1]);
         return _loc3_;
      }
      
      override public function destory() : void
      {
         super.destory();
         removeWall();
      }
      
      private function removeWall() : void
      {
         if(this._leftWall)
         {
            this._leftWall.Destroy();
            this._leftWall = null;
         }
         if(this._rightWall)
         {
            this._rightWall.Destroy();
            this._rightWall = null;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toDie")
         {
            this.goToDie();
            if(this._leftWall)
            {
               this._leftWall.Destroy();
               this._leftWall = null;
            }
            if(this._rightWall)
            {
               this._rightWall.Destroy();
               this._rightWall = null;
            }
         }
         else if(param1.frameLabel == "buildWall")
         {
            removeWall();
            _leftWall = buildWall(this.wall.left,true);
            _rightWall = buildWall(this.wall.right,true);
            this.currWallTime = this.wallTime;
         }
      }
   }
}

