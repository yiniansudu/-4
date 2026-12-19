package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import dragonBones.events.FrameEvent;
   import flash.geom.Point;
   import modules.skywars.RigidBody;
   import nape.callbacks.InteractionCallback;
   import nape.phys.Material;
   import utils.CBTypes;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3894 extends MonsterEntity
   {
      
      private var wall:Object;
      
      private var _leftWall:RigidBody;
      
      private var _rightWall:RigidBody;
      
      private var _centerWall:RigidBody;
      
      private var skill1Delay:Number;
      
      public function E3894()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.wall = this.userVo.configVo.param2.wall;
            this.skill1Delay = this.userVo.configVo.param2.skill1Delay || 2000;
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
         _leftWall = buildWall(this.wall.left,true);
         _rightWall = buildWall(this.wall.right,true);
         _centerWall = buildWall(this.wall.center,false);
         GameFrame.juggler.delayCall(toAttack,this.skill1Delay,71);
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
         if(_centerWall)
         {
            if(_centerWall.body.userData.data.data.time > 0)
            {
               _centerWall.body.userData.data.data.time -= param1;
               if(_centerWall.body.userData.data.data.time <= 0)
               {
                  _centerWall.Velocity = Vector2D.zero;
               }
            }
         }
      }
      
      private function buildWall(param1:*, param2:Boolean) : RigidBody
      {
         if(!param1)
         {
            return null;
         }
         var _loc4_:Vector2D = this.position.clone();
         _loc4_.x = _loc4_.x + param1.x;
         _loc4_.y += param1.y;
         _loc4_.y += param1.h / 2;
         var _loc3_:RigidBody = new RigidBody("kc",_loc4_);
         if(!param2)
         {
            _loc4_.y -= param1.h / 2;
            _loc3_.addBoxCollider(0,0,param1.w,param1.h,Material.ice());
         }
         else if(param1.x < 0)
         {
            _loc3_.addPolygon([new Point(-param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h)],Material.ice());
         }
         else if(param1.x > 0)
         {
            _loc3_.addPolygon([new Point(param1.w / 2,-param1.h / 2),new Point(param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h),new Point(-param1.w / 2,param1.h / 2)],Material.ice());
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
         if(this._centerWall)
         {
            this._centerWall.Destroy();
            this._centerWall = null;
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
            if(this._centerWall)
            {
               this._centerWall.Destroy();
               this._centerWall = null;
            }
         }
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
   }
}

