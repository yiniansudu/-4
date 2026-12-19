package modules.skywars
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import nape.callbacks.CbType;
   import nape.geom.Mat23;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   import utils.Physics;
   
   public class RigidBody
   {
      
      private var _allowRotation:Boolean;
      
      public var name:String;
      
      private var _body:Body;
      
      private var _Velocity:Vector2D = Vector2D.zero;
      
      private var _material:Material;
      
      private var _collisionGroup:int;
      
      private var _width:int;
      
      private var _collisionMask:Number;
      
      private var _gravMass:int;
      
      private var oldMat:Mat23;
      
      private var _type:BodyType;
      
      private var _oldP:Vector2D = new Vector2D();
      
      private var _oldRotation:Number = 0;
      
      private var _position:Vector2D;
      
      private var bType:String;
      
      private var _collisionMaskArr:Array = [];
      
      private var _space:Space;
      
      public var once:int = -1;
      
      private var _rotation:Number;
      
      public var gameObject:*;
      
      public var deleted:Boolean;
      
      public function RigidBody(param1:String, param2:Vector2D)
      {
         var _loc3_:BodyType = null;
         super();
         this.bType = param1;
         if(param1 == "st")
         {
            _loc3_ = BodyType.STATIC;
         }
         else if(param1 == "dy")
         {
            _loc3_ = BodyType.DYNAMIC;
         }
         else if(param1 == "kc")
         {
            _loc3_ = BodyType.KINEMATIC;
         }
         _body = new Body(_loc3_,new Vec2(param2.x,param2.y));
         _position = new Vector2D(param2.x,param2.y);
      }
      
      public function get rotation() : Number
      {
         if(isNaN(_rotation))
         {
            _rotation = this.body.rotation;
         }
         return _rotation;
      }
      
      public function set rotation(param1:Number) : void
      {
         _rotation = param1;
         this.body.rotation = param1;
      }
      
      public function get position_only() : Vector2D
      {
         return _position;
      }
      
      public function get position() : Vector2D
      {
         _position.setXY(this._body.position.x,this._body.position.y);
         return _position;
      }
      
      public function set position(param1:Vector2D) : void
      {
         _position = param1;
         this._body.position.setxy(param1.x,param1.y);
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         _position.setXY(param1,param2);
         this._body.position.setxy(param1,param2);
      }
      
      public function get type() : BodyType
      {
         return _type;
      }
      
      public function set type(param1:BodyType) : void
      {
         _type = param1;
         this.body.type = param1;
      }
      
      public function Awake() : void
      {
         var _loc1_:BodyUserData = new BodyUserData();
         _loc1_.body = this;
         _body.userData.data = _loc1_;
      }
      
      public function get gravMass() : int
      {
         return _gravMass;
      }
      
      public function set gravMass(param1:int) : void
      {
         _gravMass = param1;
         body.gravMass = param1;
      }
      
      public function get collisionMask() : Number
      {
         _collisionMask = this._body.shapes.at(0).filter.collisionMask;
         return _collisionMask;
      }
      
      public function set collisionMask(param1:Number) : void
      {
         var _loc2_:int = 0;
         _collisionMask = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.collisionMask = _collisionMask;
            _loc2_++;
         }
      }
      
      public function addCollisionMask(param1:int) : void
      {
         _collisionMaskArr.push(param1);
         reSetCollisionMask();
      }
      
      public function removeCollisionMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _collisionMaskArr.length)
         {
            if(_collisionMaskArr[_loc2_] == param1)
            {
               _collisionMaskArr.splice(_loc2_,1);
               break;
            }
            _loc2_++;
         }
         reSetCollisionMask();
      }
      
      private function reSetCollisionMask() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = int(_collisionMaskArr[0]);
         _loc2_ = 1;
         while(_loc2_ < _collisionMaskArr.length)
         {
            _loc1_ |= _collisionMaskArr[_loc2_];
            _loc2_++;
         }
         this.collisionMask = _loc1_;
      }
      
      public function get width() : int
      {
         return this.body.bounds.width;
      }
      
      public function get collisionGroup() : int
      {
         return _collisionGroup;
      }
      
      public function set collisionGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _collisionGroup = param1;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.collisionGroup = param1;
            _loc2_++;
         }
      }
      
      public function set sensorGroup(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.sensorGroup = param1;
            _loc2_++;
         }
      }
      
      public function set sensorMask(param1:int) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < this._body.shapes.length)
         {
            this._body.shapes.at(_loc2_).filter.sensorMask = param1;
            _loc2_++;
         }
      }
      
      public function get material() : Material
      {
         return _material;
      }
      
      public function set material(param1:Material) : void
      {
         _material = param1;
         body.setShapeMaterials(_material);
      }
      
      public function get body() : Body
      {
         return _body;
      }
      
      public function get Velocity() : Vector2D
      {
         _Velocity.setXY(this._body.velocity.x,this._body.velocity.y);
         return _Velocity;
      }
      
      public function set Velocity(param1:Vector2D) : void
      {
         _Velocity.setXY(param1.x,param1.y);
         this._body.velocity.setxy(param1.x,param1.y);
      }
      
      public function get bodyVelocity() : Vector2D
      {
         return new Vector2D(this._body.velocity.x,this._body.velocity.y);
      }
      
      public function get allowRotation() : Boolean
      {
         return _allowRotation;
      }
      
      public function set allowRotation(param1:Boolean) : void
      {
         _allowRotation = param1;
         body.allowRotation = false;
      }
      
      public function addCircleCollider(param1:Number, param2:Number, param3:Number, param4:Material = null) : void
      {
         var _loc5_:Circle = new Circle(param1,null,param4);
         _loc5_.translate(new Vec2(param2,param3));
         _body.shapes.add(_loc5_);
         initSpace();
      }
      
      private function initSpace() : void
      {
         if(_body.space)
         {
            return;
         }
         _body.space = Physics.Ins.space;
      }
      
      public function addBoxCollider(param1:Number, param2:Number, param3:Number, param4:Number, param5:Material = null) : void
      {
         var _loc6_:Polygon = new Polygon(Polygon.box(param3,param4),param5);
         _loc6_.translate(new Vec2(param1,param2));
         _body.shapes.add(_loc6_);
         initSpace();
      }
      
      public function addPolygon(param1:Array, param2:Material = null) : void
      {
         var _loc6_:int = 0;
         var _loc3_:Vec2 = null;
         var _loc5_:Vector.<Vec2> = new Vector.<Vec2>();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc3_ = new Vec2();
            _loc3_.x = param1[_loc6_].x;
            _loc3_.y = param1[_loc6_].y;
            _loc5_.push(_loc3_);
            _loc6_++;
         }
         var _loc4_:Polygon = new Polygon(_loc5_,param2);
         _body.shapes.add(_loc4_);
         _body.align();
         initSpace();
      }
      
      public function addViewRange(param1:Number, param2:Number, param3:Number, param4:Number) : void
      {
         var _loc5_:Polygon = new Polygon(Polygon.box(param3,param4),null);
         _loc5_.translate(new Vec2(param1,param2));
         _body.shapes.add(_loc5_);
         _loc5_.sensorEnabled = true;
         _loc5_.filter.collisionGroup = 0;
         initSpace();
      }
      
      public function setSensor(param1:Boolean, param2:int, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:Shape = null;
         _loc5_ = 0;
         while(_loc5_ < this.body.shapes.length)
         {
            _loc4_ = this.body.shapes.at(_loc5_);
            _loc4_.sensorEnabled = param1;
            if(param1)
            {
               _loc4_.filter.sensorGroup = param2;
               _loc4_.filter.sensorMask = param3;
            }
            _loc5_++;
         }
      }
      
      public function doInAdvance(param1:Number) : void
      {
         if(!(_oldP.x == this._body.position.x && _oldP.y == this._body.position.y))
         {
            if(gameObject)
            {
               gameObject.Position = new Vector2D(this._body.position.x,this._body.position.y);
            }
            _oldP.x = this._body.position.x;
            _oldP.y = this._body.position.y;
         }
         if(_oldRotation != this.body.rotation)
         {
            if(gameObject)
            {
               gameObject.rotation = this.body.rotation * 180 / 3.141592653589793;
            }
            _oldRotation = this.body.rotation;
         }
         if(Velocity.length > 0 && allowRotation)
         {
            if(gameObject)
            {
               gameObject.rotation = Velocity.angle2;
            }
            this.body.rotation = Velocity.angle;
            _oldRotation = this.body.rotation;
         }
      }
      
      public function addCbTypes(param1:CbType) : void
      {
         body.cbTypes.add(param1);
      }
      
      public function setSize(param1:Rectangle) : void
      {
         if(!oldMat)
         {
            oldMat = new Mat23();
         }
         if(oldMat.a != 1)
         {
            body.transformShapes(new Mat23(1,0,0,1,-oldMat.tx,-oldMat.ty));
            oldMat.a = 1 / oldMat.a;
            oldMat.d = 1 / oldMat.d;
            oldMat.tx = oldMat.ty = 0;
            body.transformShapes(oldMat);
         }
         var _loc5_:Number = param1.left + param1.width / 2;
         var _loc4_:Number = param1.top + param1.height / 2;
         var _loc2_:Mat23 = new Mat23();
         _loc2_.tx = _loc5_;
         _loc2_.ty = _loc4_;
         var _loc6_:int = param1.width;
         var _loc3_:int = param1.height;
         if(_loc6_ == 0)
         {
            _loc6_ = 1;
         }
         if(_loc3_ == 0)
         {
            _loc3_ = 1;
         }
         _loc2_.a = _loc6_;
         _loc2_.d = _loc3_;
         body.transformShapes(_loc2_);
         oldMat = _loc2_;
      }
      
      public function Destroy() : void
      {
         deleted = true;
         if(this.body)
         {
            if(this.body.space)
            {
               this.body.space.bodies.remove(this.body);
            }
            this._body = null;
         }
      }
      
      public function SetBody(param1:Body) : void
      {
         this._body = param1;
      }
      
      public function setMaterial(param1:Object) : void
      {
         var _loc2_:Material = new Material();
         if(param1.hasOwnProperty("staticFriction"))
         {
            _loc2_.staticFriction = param1.staticFriction;
         }
         if(param1.hasOwnProperty("density"))
         {
            _loc2_.density = param1.density;
         }
         if(param1.hasOwnProperty("dynamicFriction"))
         {
            _loc2_.dynamicFriction = param1.dynamicFriction;
         }
         if(param1.hasOwnProperty("elasticity"))
         {
            _loc2_.elasticity = param1.elasticity;
         }
         if(param1.hasOwnProperty("rollingFriction"))
         {
            _loc2_.rollingFriction = param1.rollingFriction;
         }
         this.material = _loc2_;
      }
      
      public function set active(param1:Boolean) : void
      {
         if(this.body)
         {
            if(param1 && !this.body.space)
            {
               this.body.space = Physics.Ins.space;
            }
            else if(!param1)
            {
               this.body.space = null;
            }
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

