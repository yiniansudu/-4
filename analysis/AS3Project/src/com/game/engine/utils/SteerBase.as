package com.game.engine.utils
{
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.Vector2D;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   
   public class SteerBase implements IAnimatable
   {
      
      protected var _position:Vector2D;
      
      protected var _velocity:Vector2D;
      
      private var maxSpeed:Number = 2;
      
      protected var _steerForce:Vector2D = new Vector2D();
      
      private var _display:Sprite;
      
      private var _arrivalDistance:Number = 120;
      
      private var _avoidDistance:Number = 30;
      
      private var _debugSprite:Sprite;
      
      private var _isAvoiding:Boolean;
      
      private var _wanderAngle:Number = 0;
      
      public var MaxForce:Number = 1;
      
      public var isBounce:Boolean = false;
      
      public var isLeader:Boolean;
      
      public var mass:Number = 20;
      
      private var _inSightDist:Number = 100;
      
      private var _tooCloseDist:Number = 30;
      
      private var _viewRectange:Rectangle = new Rectangle(0,0,400,400);
      
      private var _isDie:Boolean;
      
      private var _pathIndex:int = 0;
      
      private var _pathThreshold:int = 16;
      
      private var _id:int;
      
      private var _followArrived:Boolean;
      
      private var _avoidShape:Shape;
      
      public function SteerBase()
      {
         super();
         _velocity = new Vector2D();
      }
      
      public function advanceTime(param1:Number) : void
      {
         SteerForce = _steerForce;
         SteerForce = SteerForce.multiply(1 / mass);
         Velocity = _velocity.add(SteerForce);
         Position = Position.add(Velocity);
         if(this.Display)
         {
            UpdateDisplayPosition();
            if(Velocity.angle != 0)
            {
               this.Display.rotation = Velocity.angle * 180 / 3.141592653589793;
            }
         }
         _steerForce.zero();
         if(isBounce)
         {
            bounce();
         }
      }
      
      public function UpdateDisplayPosition() : void
      {
         if(this.Display)
         {
            this.Display.x = Position.x;
            this.Display.y = Position.y;
         }
      }
      
      public function seek(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.subtract(this.Position);
         _loc2_.normalize();
         _loc2_ = _loc2_.multiply(MaxSpeed);
         var _loc3_:Vector2D = _loc2_.subtract(_velocity);
         _steerForce = _steerForce.add(_loc3_);
      }
      
      public function arrive(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.subtract(this.Position);
         _loc2_ = _loc2_.normalize();
         var _loc4_:Number = this.Position.dist(param1);
         if(_loc4_ < _arrivalDistance)
         {
            _loc2_ = _loc2_.multiply(MaxSpeed * (_loc4_ / _arrivalDistance));
         }
         else
         {
            _loc2_ = _loc2_.multiply(MaxSpeed);
         }
         var _loc3_:Vector2D = _loc2_.subtract(_velocity);
         _steerForce = _steerForce.add(_loc3_);
      }
      
      public function followPath(param1:Vector.<Vector2D>, param2:Boolean = true) : void
      {
         var _loc4_:Vector2D = param1[_pathIndex];
         var _loc3_:Number = Position.dist(_loc4_);
         if(_loc3_ < this.pathThreshold)
         {
            if(_pathIndex >= param1.length - 1)
            {
               if(param2)
               {
                  this._pathIndex = 0;
               }
               else
               {
                  this.arrive(_loc4_);
                  this._followArrived = true;
               }
            }
            else
            {
               this._pathIndex++;
            }
         }
         else
         {
            this.seek(_loc4_);
         }
      }
      
      public function flee(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.subtract(this.Position);
         _loc2_ = _loc2_.normalize();
         _loc2_ = _loc2_.multiply(MaxSpeed);
         var _loc3_:Vector2D = _loc2_.subtract(Velocity);
         _steerForce = _steerForce.subtract(_loc3_);
      }
      
      public function pursue(param1:SteerBase) : void
      {
         var _loc4_:Number = param1.Position.dist(this.Position);
         var _loc2_:Number = _loc4_ / maxSpeed;
         var _loc3_:Vector2D = param1.Velocity.multiply(_loc2_);
         _loc3_ = param1.Position.add(_loc3_);
         seek(_loc3_);
      }
      
      public function evade(param1:SteerBase) : void
      {
         var _loc4_:Number = param1.Position.dist(this.Position);
         var _loc2_:Number = _loc4_ / maxSpeed;
         var _loc3_:Vector2D = param1.Velocity.multiply(_loc2_);
         _loc3_ = param1.Position.add(_loc3_);
         flee(_loc3_);
      }
      
      public function wander() : void
      {
         if(isAvoiding)
         {
            return;
         }
         var _loc5_:Number = 200;
         var _loc2_:Vector2D = this.Velocity.clone();
         _loc2_.normalize();
         var _loc1_:Vector2D = _loc2_.multiply(_loc5_);
         var _loc4_:Vector2D = new Vector2D();
         _loc4_.length = 50;
         _loc4_.angle = Math.random() * 3.141592653589793 * 2;
         var _loc3_:Vector2D = _loc1_.add(_loc4_);
         SteerForce = SteerForce.add(_loc3_);
      }
      
      public function get Display() : Sprite
      {
         return _display;
      }
      
      public function set Display(param1:Sprite) : void
      {
         _display = param1;
      }
      
      public function get Position() : Vector2D
      {
         return _position;
      }
      
      public function set Position(param1:Vector2D) : void
      {
         _position = param1;
      }
      
      public function get Velocity() : Vector2D
      {
         return _velocity;
      }
      
      public function set Velocity(param1:Vector2D) : void
      {
         if(isNaN(param1.x))
         {
            trace("value: " + param1);
         }
         param1.truncate(maxSpeed);
         _velocity = param1;
      }
      
      public function get MaxSpeed() : Number
      {
         return maxSpeed;
      }
      
      public function set MaxSpeed(param1:Number) : void
      {
         maxSpeed = param1;
      }
      
      public function get SteerForce() : Vector2D
      {
         return _steerForce;
      }
      
      public function set SteerForce(param1:Vector2D) : void
      {
         param1.truncate(MaxForce);
         _steerForce = param1;
      }
      
      public function get arrivalDistance() : Number
      {
         return _arrivalDistance;
      }
      
      public function set arrivalDistance(param1:Number) : void
      {
         _arrivalDistance = param1;
      }
      
      public function get avoidDistance() : Number
      {
         return _avoidDistance;
      }
      
      public function set avoidDistance(param1:Number) : void
      {
         _avoidDistance = param1;
      }
      
      public function get isAvoiding() : Boolean
      {
         return _isAvoiding;
      }
      
      public function get tooCloseDist() : Number
      {
         return _tooCloseDist;
      }
      
      public function set tooCloseDist(param1:Number) : void
      {
         _tooCloseDist = param1;
      }
      
      public function get inSightDist() : Number
      {
         return _inSightDist;
      }
      
      public function set inSightDist(param1:Number) : void
      {
         _inSightDist = param1;
      }
      
      public function DebugDraw(param1:Sprite) : void
      {
         if(!this._debugSprite)
         {
            this._debugSprite = new Sprite();
            this._debugSprite.cacheAsBitmap = true;
            param1.addChild(this._debugSprite);
         }
         var _loc2_:Graphics = _debugSprite.graphics;
         _loc2_.lineStyle(1,0);
         _loc2_.lineTo(Position.x,Position.y);
      }
      
      public function DebugDisplay() : void
      {
         var _loc1_:Number = 8;
         var _loc2_:Sprite = new Sprite();
         _loc2_.graphics.clear();
         _loc2_.graphics.lineStyle(1,0);
         _loc2_.graphics.beginFill(16711680 * Math.random());
         _loc2_.graphics.moveTo(_loc1_,0);
         _loc2_.graphics.lineTo(-_loc1_,_loc1_ / 2);
         _loc2_.graphics.lineTo(-_loc1_,-_loc1_ / 2);
         _loc2_.graphics.lineTo(_loc1_,0);
         _loc2_.graphics.endFill();
         _loc2_.graphics.beginFill(16711680 * Math.random());
         _loc2_.graphics.drawCircle(0,0,4);
         this.Display = _loc2_;
      }
      
      private function isOnLeadSight(param1:SteerBase, param2:Vector2D) : Boolean
      {
         if(param1.Position.dist(this.Position) < 50 || param2.dist(this.Position) < 50)
         {
            return true;
         }
         return false;
      }
      
      public function Debug() : void
      {
      }
      
      public function Destroy() : void
      {
         _isDie = true;
         if(Display && Display.parent && Display.parent.contains(Display))
         {
            Display.parent.removeChild(Display);
         }
      }
      
      public function get Id() : int
      {
         return _id;
      }
      
      public function set Id(param1:int) : void
      {
         _id = param1;
      }
      
      public function get viewRectange() : Rectangle
      {
         return _viewRectange;
      }
      
      public function set viewRectange(param1:Rectangle) : void
      {
         _viewRectange = param1;
      }
      
      public function handHurt(param1:Object) : void
      {
      }
      
      public function OnSensorEnter(param1:Object) : void
      {
      }
      
      public function OnSensorEnter2(param1:Object) : void
      {
      }
      
      public function OnSensorExit(param1:Object) : void
      {
      }
      
      public function handBulletHit(param1:Object, param2:Object) : void
      {
      }
      
      public function handOnMan(param1:Object, param2:Object) : void
      {
      }
      
      public function handExitMan(param1:Object, param2:Object) : void
      {
      }
      
      public function get isDie() : Boolean
      {
         return _isDie;
      }
      
      public function get pathThreshold() : int
      {
         return _pathThreshold;
      }
      
      public function set pathThreshold(param1:int) : void
      {
         _pathThreshold = param1;
      }
      
      public function get followArrived() : Boolean
      {
         return _followArrived;
      }
      
      public function get pathIndex() : int
      {
         return _pathIndex;
      }
      
      public function set pathIndex(param1:int) : void
      {
         _pathIndex = param1;
      }
      
      private function tooClose(param1:Number) : Boolean
      {
         if(param1 < this.tooCloseDist)
         {
            return true;
         }
         return false;
      }
      
      private function inSight(param1:SteerBase, param2:Number) : Boolean
      {
         if(param2 > _inSightDist)
         {
            return false;
         }
         var _loc5_:Vector2D = this.Velocity.clone().normalize();
         var _loc3_:Vector2D = param1.Position.subtract(this.Position);
         var _loc4_:Number = _loc3_.dotProd(_loc5_);
         if(_loc4_ < 0)
         {
            return false;
         }
         return true;
      }
      
      private function bounce() : void
      {
         if(_position.x < _viewRectange.x)
         {
            _position.x = _viewRectange.x;
            _velocity.x *= -1;
         }
         else if(_position.x > _viewRectange.width)
         {
            _position.x = _viewRectange.width;
            _velocity.x *= -1;
         }
         if(_position.y < _viewRectange.y)
         {
            _position.y = 0;
            _velocity.y *= -1;
         }
         else if(_position.y > _viewRectange.height)
         {
            _position.y = _viewRectange.height;
            _velocity.y *= -1;
         }
      }
   }
}

