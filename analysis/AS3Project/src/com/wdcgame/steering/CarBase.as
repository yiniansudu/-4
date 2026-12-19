package com.wdcgame.steering
{
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.Vector2D;
   import flash.display.Graphics;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   
   public class CarBase implements IAnimatable
   {
      
      protected var _position:Vector2D = Vector2D.weak(100,100);
      
      protected var _velocity:Vector2D = Vector2D.zero;
      
      private var _maxSpeed:Number = 100;
      
      protected var _steerForce:Vector2D = new Vector2D();
      
      private var _display:Sprite;
      
      public var end:Vector2D;
      
      private var _arrivalDistance:Number = 120;
      
      private var _avoidDistance:Number = 30;
      
      private var _debugSprite:Sprite;
      
      private var _isAvoiding:Boolean;
      
      private var _wanderAngle:Number = 0;
      
      public var MaxForce:Number = 1;
      
      public var isBounce:Boolean = false;
      
      public var isLeader:Boolean;
      
      public var mass:Number = 1;
      
      private var _inSightDist:Number = 100;
      
      private var _tooCloseDist:Number = 30;
      
      private var _viewRectange:Rectangle = new Rectangle(0,0,400,400);
      
      private var _isDie:Boolean;
      
      private var _pathIndex:int = 0;
      
      private var _pathThreshold:int = 16;
      
      private var _id:Number;
      
      private var _followArrived:Boolean;
      
      private var _avoidShape:Shape;
      
      public function CarBase()
      {
         super();
         _velocity = new Vector2D();
      }
      
      public function OnDestroy() : void
      {
      }
      
      public function advanceTime(param1:Number) : void
      {
         SteerForce = _steerForce;
         SteerForce = SteerForce.multiply(1 / mass);
         Velocity = _velocity.add(SteerForce);
         Position = Position.add(Velocity.multiply(param1));
         if(this.Display)
         {
            UpdateDisplayPosition();
            this.Display.rotation = Velocity.angle * 180 / 3.141592653589793;
         }
         _steerForce.zero();
         if(isBounce)
         {
            bounce();
         }
      }
      
      public function UpdateDisplayPosition() : void
      {
         this.Display.x = Position.x;
         this.Display.y = Position.y;
      }
      
      public function missile(param1:Vector2D) : void
      {
         var _loc2_:Vector2D = param1.subtract(this.Position);
         _loc2_.normalize();
         _loc2_ = _loc2_.multiply(MaxSpeed);
         _steerForce = _loc2_;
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
      
      public function pursue(param1:CarBase) : void
      {
         var _loc4_:Number = param1.Position.dist(this.Position);
         var _loc2_:Number = _loc4_ / _maxSpeed;
         var _loc3_:Vector2D = param1.Velocity.multiply(_loc2_);
         _loc3_ = param1.Position.add(_loc3_);
         seek(_loc3_);
      }
      
      public function evade(param1:CarBase) : void
      {
         var _loc4_:Number = param1.Position.dist(this.Position);
         var _loc2_:Number = _loc4_ / _maxSpeed;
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
         }
         param1.truncate(_maxSpeed);
         _velocity = param1;
      }
      
      public function get MaxSpeed() : Number
      {
         return _maxSpeed;
      }
      
      public function set MaxSpeed(param1:Number) : void
      {
         _maxSpeed = param1;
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
         _loc2_.clear();
         _loc2_.lineStyle(1,0);
         _loc2_.lineStyle(1,255);
         _loc2_.lineTo(Velocity.x,Velocity.y);
         _loc2_.lineStyle(1,16711680);
         _loc2_.moveTo(0,0);
         _loc2_.lineTo(SteerForce.x,SteerForce.y);
         _debugSprite.x = Position.x;
         _debugSprite.y = Position.y;
      }
      
      public function CreateDebugDisplay() : void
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
         this.Display.x = this.Position.x;
         this.Display.y = this.Position.y;
      }
      
      public function avoid(param1:Vector.<Circle>) : void
      {
         var _loc11_:int = 0;
         var _loc4_:Circle = null;
         var _loc10_:Vector2D = null;
         var _loc7_:Vector2D = null;
         var _loc3_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc2_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc9_:Vector2D = null;
         var _loc8_:Number = NaN;
         _loc11_ = 0;
         while(_loc11_ < param1.length)
         {
            _loc4_ = param1[_loc11_];
            _loc10_ = _velocity.clone().normalize();
            _loc7_ = _loc10_.multiply(avoidDistance);
            _loc3_ = _loc4_.position.subtract(this.Position);
            _loc6_ = _loc3_.dotProd(_loc10_);
            if(_loc6_ > 0)
            {
               _loc2_ = _loc10_.multiply(_loc6_);
               _loc5_ = _loc7_.length + 20 + _loc4_.radius;
               if(_loc2_.length < _loc5_)
               {
                  _loc9_ = _loc10_.multiply(MaxSpeed);
                  _loc9_.angle = _loc9_.angle + _loc3_.sign(_loc10_) * 3.141592653589793 / 2;
                  _loc8_ = 1 - _loc2_.length / _loc5_;
                  _loc9_ = _loc9_.multiply(_loc8_);
                  _steerForce = _steerForce.add(_loc9_);
                  _velocity = _velocity.multiply(_loc2_.length / _loc5_);
                  _isAvoiding = true;
               }
            }
            else
            {
               _isAvoiding = false;
            }
            _loc11_++;
         }
      }
      
      public function avoid2(param1:Vector.<Circle>) : void
      {
         var _loc6_:Circle = null;
         var _loc9_:int = 0;
         var _loc3_:Circle = null;
         var _loc4_:Vector2D = null;
         var _loc2_:Number = this.Velocity.length / _maxSpeed;
         var _loc8_:Vector2D = this.Position.add(this.Velocity.clone().normalize().multiply(avoidDistance * _loc2_));
         var _loc7_:Vector2D = this.Position.add(this.Velocity.clone().normalize().multiply(avoidDistance * 0.5 * _loc2_));
         var _loc5_:Vector2D = new Vector2D();
         if(!_avoidShape)
         {
            _avoidShape = new Shape();
            this.Display.addChild(_avoidShape);
         }
         _loc9_ = 0;
         while(_loc9_ < param1.length)
         {
            _loc3_ = param1[_loc9_];
            if(lineIntersectsCircle(_loc8_,_loc7_,_loc3_))
            {
               if(_loc3_ && (_loc6_ == null || this.Position.dist(_loc3_.position) < this.Position.dist(_loc6_.position)))
               {
                  _loc6_ = _loc3_;
               }
            }
            _loc9_++;
         }
         trace("most: " + _loc6_);
         if(_loc6_)
         {
            _loc6_.alpha = 0.1;
            _loc4_ = _loc8_.subtract(_loc6_.position);
            _loc4_.normalize();
            if(_loc4_.y == 0)
            {
               _loc4_.x = 0;
               _loc4_.y = 1;
            }
            if(_loc4_.x == 0)
            {
               _loc4_.x = 1;
               _loc4_.y = 0;
            }
            _loc5_ = _loc4_ = _loc4_.multiply(MaxForce);
         }
         _steerForce = _steerForce.add(_loc5_);
      }
      
      private function lineIntersectsCircle(param1:Vector2D, param2:Vector2D, param3:Circle) : Boolean
      {
         if(param1.dist(param3.position) <= param3.radius || param2.dist(param3.position) <= param3.radius)
         {
            return true;
         }
         if(this.Position.dist(param3.position) <= param3.radius)
         {
            return true;
         }
         if(this.Position.dist(param3.position) <= this.avoidDistance)
         {
            return true;
         }
         return false;
      }
      
      public function flock(param1:Vector.<CarBase>) : void
      {
         var _loc7_:int = 0;
         var _loc2_:CarBase = null;
         var _loc6_:Number = NaN;
         var _loc5_:Vector2D = this.Velocity.clone();
         var _loc4_:Vector2D = new Vector2D();
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc2_ = param1[_loc7_];
            if(_loc2_ != this)
            {
               _loc6_ = this.Position.dist(_loc2_.Position);
               if(inSight(_loc2_,_loc6_))
               {
                  _loc5_ = _loc5_.add(_loc2_.Velocity);
                  _loc4_ = _loc4_.add(_loc2_.Position);
                  _loc3_++;
                  if(tooClose(_loc6_))
                  {
                     flee(_loc2_.Position);
                  }
               }
            }
            _loc7_++;
         }
         if(_loc3_ > 0)
         {
            _loc5_ = _loc5_.divide(_loc3_);
            _loc4_ = _loc4_.divide(_loc3_);
            seek(_loc4_);
            SteerForce = SteerForce.add(_loc5_.subtract(this.Velocity));
         }
      }
      
      public function flock2(param1:Vector.<ICar>, param2:Vector2D, param3:CarBase) : void
      {
         var _loc5_:Vector2D = null;
         var _loc4_:Vector2D = null;
         var _loc6_:Vector2D = null;
         if(this.isLeader)
         {
            this.seek(param2);
         }
         else
         {
            _loc5_ = new Vector2D();
            _loc4_ = param3.Velocity.clone();
            _loc4_ = _loc4_.normalize();
            _loc4_ = _loc4_.multiply(30);
            _loc5_ = param3.Position.add(_loc4_);
            _loc4_ = _loc4_.multiply(-1);
            _loc6_ = param3.Position.clone();
            _loc6_ = _loc6_.add(_loc4_);
            if(isOnLeadSight(param3,_loc5_))
            {
               evade(param3);
            }
            arrive(_loc6_);
            _steerForce = _steerForce.add(separation(param1));
         }
      }
      
      private function isOnLeadSight(param1:CarBase, param2:Vector2D) : Boolean
      {
         if(param1.Position.dist(this.Position) < 50 || param2.dist(this.Position) < 50)
         {
            return true;
         }
         return false;
      }
      
      public function Sep(param1:Vector.<ICar>) : void
      {
         _steerForce = _steerForce.add(separation(param1));
      }
      
      protected function separation(param1:Vector.<ICar>) : Vector2D
      {
         var _loc7_:int = 0;
         var _loc2_:CarBase = null;
         var _loc6_:Vector2D = null;
         var _loc5_:Vector2D = new Vector2D();
         var _loc4_:Vector2D = new Vector2D();
         var _loc3_:int = 0;
         _loc7_ = 0;
         while(_loc7_ < param1.length)
         {
            _loc2_ = param1[_loc7_] as CarBase;
            if(_loc2_ != this)
            {
               _loc6_ = _loc2_.Position.subtract(this.Position);
               if(_loc6_.length < this.tooCloseDist)
               {
                  _loc4_ = _loc4_.add(_loc6_);
                  _loc3_++;
               }
            }
            _loc7_++;
         }
         if(_loc3_ > 0)
         {
            _loc4_ = _loc4_.divide(_loc3_);
            _loc4_ = _loc4_.multiply(-1);
         }
         _loc4_.normalize();
         return _loc4_.multiply(this.tooCloseDist);
      }
      
      public function queueTo(param1:Vector2D, param2:Vector.<ICar>, param3:Vector.<Circle>) : void
      {
         this.arrive(param1);
         var _loc4_:Vector2D = new Vector2D();
         _loc4_ = separation(param2);
         if(param3)
         {
            avoid2(param3);
         }
         _steerForce = _steerForce.add(_loc4_);
      }
      
      protected function getNear(param1:Vector.<ICar>) : CarBase
      {
         var _loc3_:CarBase = null;
         var _loc6_:int = 0;
         var _loc4_:CarBase = null;
         var _loc5_:Vector2D = this.Position.clone();
         var _loc2_:Vector2D = this.Velocity.clone();
         _loc2_ = _loc2_.normalize();
         _loc2_ = _loc2_.multiply(this.avoidDistance);
         _loc5_ = _loc5_.add(_loc2_);
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_] as CarBase;
            if(_loc4_ != this && _loc5_.dist(_loc4_.Position) <= this.avoidDistance)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc6_++;
         }
         return _loc3_;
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
      
      public function get Id() : Number
      {
         return _id;
      }
      
      public function set Id(param1:Number) : void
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
      
      public function handBulletHit(param1:Object, param2:Object) : void
      {
      }
      
      public function handOnMan(param1:Object, param2:Object) : void
      {
      }
      
      public function handExitMan(param1:Object, param2:Object) : void
      {
      }
      
      public function handOnWall(param1:Object, param2:Object) : void
      {
      }
      
      public function handExitWall(param1:Object, param2:Object) : void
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
      
      private function inSight(param1:CarBase, param2:Number) : Boolean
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

