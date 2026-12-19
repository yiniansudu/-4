package utils
{
   import com.game.utils.Vector2D;
   import flash.geom.Rectangle;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.shape.Shape;
   import nape.space.Space;
   
   public class Terrain
   {
      
      private var space:Space;
      
      private var _bds:Vector.<Body> = new Vector.<Body>();
      
      public function Terrain(param1:Space)
      {
         super();
         this.space = param1;
      }
      
      public function createBox(param1:Rectangle, param2:String, param3:BodyType = null, param4:String = "re", param5:Array = null) : Body
      {
         var _loc6_:Body = null;
         var _loc7_:Shape = null;
         var _loc10_:Vec2 = Vector2D.getVec2(param1.x,param1.y);
         if(param3)
         {
            _loc6_ = new Body(param3,_loc10_);
         }
         else
         {
            _loc6_ = new Body(BodyType.STATIC,_loc10_);
         }
         if(param4 == "cr")
         {
            _loc7_ = new Circle(param1.width / 2);
         }
         else if(param4 == "pl")
         {
            _loc7_ = this.addPolygon(param5);
         }
         else
         {
            _loc7_ = new Polygon(Polygon.box(param1.width,param1.height,true));
         }
         _loc6_.shapes.add(_loc7_);
         var _loc8_:int = 256;
         switch(param2)
         {
            case "createMonsterTrigger":
               _loc7_.sensorEnabled = true;
               _loc6_.cbTypes.add(CBTypes.createMonsterCbType);
               _loc8_ = 512;
               break;
            case "createJITrigger":
               _loc7_.sensorEnabled = true;
               _loc6_.cbTypes.add(CBTypes.createMonsterCbType);
               _loc8_ = 512;
               break;
            case "battleGateWay":
               _loc7_.sensorEnabled = true;
               _loc6_.cbTypes.add(CBTypes.gatewayCbType);
               break;
            case "groupItem":
               _loc8_ = 32768;
               _loc6_.cbTypes.add(CBTypes.itemCbType);
               _loc7_.filter.collisionMask = 0x0100 | 0x0800 | 0x8000;
               break;
            case GroupType.ICE:
               _loc8_ = 2048;
               _loc6_.cbTypes.add(CBTypes.groundType);
               _loc7_.material.staticFriction = _loc7_.material.dynamicFriction = 0;
               break;
            case "horse":
               _loc6_.cbTypes.add(CBTypes.horseCbType);
               _loc7_.filter.collisionMask = 0x0100 | 0x0800 | 1 | 2;
               break;
            case "wall":
               _loc7_.material.staticFriction = 0;
               _loc7_.material.dynamicFriction = 0;
               _loc8_ = 1024;
               break;
            case "ground":
               _loc8_ = 2048;
               _loc6_.cbTypes.add(CBTypes.groundType);
               break;
            case GroupType.EDGE:
               _loc7_.material.staticFriction = 0;
               _loc7_.material.dynamicFriction = 0;
               _loc8_ = 8192;
               _loc6_.cbTypes.add(CBTypes.edgeType);
               break;
            case GroupType.EDGE_FLY:
               _loc7_.material.staticFriction = 0;
               _loc7_.material.dynamicFriction = 0;
               _loc8_ = 2097152;
               _loc6_.cbTypes.add(CBTypes.edgeFlyType);
               break;
            case GroupType.WALL2:
               _loc7_.material.staticFriction = 0;
               _loc7_.material.dynamicFriction = 0;
               _loc8_ = 262144;
               _loc6_.cbTypes.add(CBTypes.wall2);
               break;
            case GroupType.EDGE_ROLE:
               _loc7_.material.staticFriction = 0;
               _loc7_.material.dynamicFriction = 0;
               _loc8_ = 16384;
               _loc6_.cbTypes.add(CBTypes.edgeRoleType);
               _loc6_.cbTypes.add(CBTypes.groundType);
               _loc7_.filter.collisionMask = 1 | 2 | 0x010000;
               if(BattleModelManager.getIns().isTeam)
               {
                  _loc7_.filter.collisionMask = 1 | 0x010000;
               }
               break;
            case GroupType.DROP_ITEM:
               _loc7_.filter.collisionGroup = 4096;
               _loc7_.filter.collisionMask = -62465;
               _loc7_.material.dynamicFriction = 0;
               _loc7_.material.staticFriction = 0;
               _loc6_.cbTypes.add(CBTypes.dropItemCbType);
               _loc6_.allowRotation = false;
               break;
            case GroupType.SAND:
               _loc8_ = 2048;
               _loc6_.cbTypes.add(CBTypes.groundType);
               param2 = GroupType.SAND;
               _loc7_.material.staticFriction = _loc7_.material.dynamicFriction = 0;
               break;
            default:
               _loc6_.cbTypes.add(CBTypes.floorCbType);
         }
         var _loc9_:BodyUserData = new BodyUserData();
         _loc9_.group = param2;
         _loc6_.userData.data = _loc9_;
         _loc7_.filter.collisionGroup = _loc8_;
         _loc7_.filter.fluidGroup = _loc8_;
         _loc6_.space = this.space;
         _bds.push(_loc6_);
         return _loc6_;
      }
      
      public function removeWall() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Body = null;
         _loc2_ = 0;
         while(_loc2_ < _bds.length)
         {
            _loc1_ = _bds[_loc2_];
            if(_loc1_.userData.data.group == "wall")
            {
               space.bodies.remove(_loc1_);
            }
            _loc2_++;
         }
      }
      
      public function removeRightWall() : void
      {
         var _loc1_:Body = null;
         var _loc3_:int = 0;
         var _loc2_:Body = null;
         _loc3_ = 0;
         while(_loc3_ < _bds.length)
         {
            _loc2_ = _bds[_loc3_];
            if(_loc2_.userData.data.group == "wall")
            {
               if(!_loc1_)
               {
                  _loc1_ = _loc2_;
               }
               else if(_loc2_.position.x > _loc1_.position.x)
               {
                  _loc1_ = _loc2_;
               }
            }
            _loc3_++;
         }
         space.bodies.remove(_loc1_);
      }
      
      public function getBodys() : Vector.<Body>
      {
         return _bds;
      }
      
      public function createRopeEnd(param1:int, param2:int, param3:int, param4:int, param5:int) : Vector.<Body>
      {
         var _loc6_:Vector.<Body> = new Vector.<Body>();
         var _loc7_:Body = new Body(BodyType.STATIC,new Vec2(param2,param3));
         var _loc9_:Circle = new Circle(param1);
         _loc7_.shapes.add(_loc9_);
         _loc7_.space = space;
         _loc9_.material.elasticity = 1;
         _loc9_.filter.collisionGroup = 0;
         var _loc10_:Body = new Body(BodyType.STATIC,new Vec2(param4,param5));
         var _loc8_:Circle = new Circle(10);
         _loc10_.shapes.add(_loc8_);
         _loc10_.space = space;
         _loc8_.material.elasticity = 1;
         _loc8_.filter.collisionGroup = 0;
         _loc6_.push(_loc7_,_loc10_);
         return _loc6_;
      }
      
      public function addPolygon(param1:Array, param2:Material = null) : Polygon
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
         return new Polygon(_loc5_,param2);
      }
   }
}

