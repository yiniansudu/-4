package viewers.component
{
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.geom.Rectangle;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import nape.constraint.PivotJoint;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.Compound;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   import viewers.entitys.others.BEntity;
   
   public class Bridge extends Entity
   {
      
      private var _ground:Body;
      
      private var _rope1:Body;
      
      private var _rope2:Body;
      
      private var _com:Compound;
      
      private var _p1Pos:Vec2;
      
      private var _p2Pos:Vec2;
      
      private var _piv1:PivotJoint;
      
      private var _piv2:PivotJoint;
      
      public function Bridge()
      {
         super();
         _com = new Compound();
         _com.space = Physics.Ins.space;
      }
      
      public function draw() : void
      {
         var _loc3_:String = properties.properties.assetLink;
         var _loc2_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
         var _loc1_:Class = AssetManager.getIns().getClass(_loc2_,_loc3_);
         this.position = new Vector2D(this.properties.x + this.properties.width / 2,this.properties.y + this.properties.height / 2);
         buildByMc(new _loc1_());
      }
      
      public function buildGround(param1:DisplayObject, param2:int, param3:int, param4:DisplayObject) : void
      {
         var _loc6_:Rectangle = new Rectangle();
         _loc6_.x = param2;
         _loc6_.y = param3;
         param1.x = _loc6_.x;
         param1.y = _loc6_.y;
         _loc6_.width = param1.width;
         _loc6_.height = param1.height;
         _ground = Physics.Ins.createBox(_loc6_);
         _ground.allowRotation = true;
         _ground.cbTypes.add(CBTypes.groundType);
         _ground.shapes.at(0).filter.collisionGroup = 2048;
         _ground.shapes.at(0).filter.collisionMask = -263169;
         var _loc7_:BodyUserData = new BodyUserData();
         _loc7_.group = "ground";
         param4.x = param4.y = 0;
         var _loc5_:BEntity = new BEntity();
         _loc5_.position = new Vector2D(_loc6_.x,_loc6_.y);
         _loc5_.display.addChild(param4);
         _loc5_.setPhysicsBody(_ground);
         BattleMap.Ins.addChild2(_loc5_.display);
         _loc7_.entity = _loc5_;
         _ground.userData.data = _loc7_;
      }
      
      public function buildRope1(param1:DisplayObject, param2:int, param3:int) : void
      {
         var _loc5_:Rectangle = new Rectangle();
         _loc5_.x = param2;
         _loc5_.y = param3;
         param1.x = _loc5_.x;
         param1.y = _loc5_.y;
         _loc5_.width = param1.width;
         _loc5_.height = param1.height;
         _rope1 = Physics.Ins.createBox(_loc5_);
         _rope1.allowRotation = true;
         var _loc6_:BodyUserData = new BodyUserData();
         param1.x = param1.y = 0;
         var _loc4_:BEntity = new BEntity();
         _loc4_.position = new Vector2D(_loc5_.x,_loc5_.y);
         _loc4_.display.addChild(param1);
         _loc4_.setPhysicsBody(_rope1);
         BattleMap.Ins.addChild2(_loc4_.display);
         _loc6_.entity = _loc4_;
         _rope1.shapes.at(0).filter.collisionGroup = 0;
         _rope1.userData.data = _loc6_;
      }
      
      public function buildRope2(param1:DisplayObject, param2:int, param3:int) : void
      {
         var _loc5_:Rectangle = new Rectangle();
         _loc5_.x = param2;
         _loc5_.y = param3;
         param1.x = _loc5_.x;
         param1.y = _loc5_.y;
         _loc5_.width = param1.width;
         _loc5_.height = param1.height;
         _rope2 = Physics.Ins.createBox(_loc5_);
         _rope2.allowRotation = true;
         _rope2.shapes.at(0).filter.collisionGroup = 0;
         var _loc6_:BodyUserData = new BodyUserData();
         var _loc4_:BEntity = new BEntity();
         _loc4_.position = new Vector2D(_loc5_.x,_loc5_.y);
         _loc4_.display.addChild(param1);
         _loc4_.setPhysicsBody(_rope2);
         param1.x = param1.y = 0;
         BattleMap.Ins.addChild2(_loc4_.display);
         _loc6_.entity = _loc4_;
         _rope2.shapes.at(0).filter.collisionGroup = 0;
         _rope2.userData.data = _loc6_;
      }
      
      public function buildByMc(param1:MovieClip) : void
      {
         buildGround(param1.g,param1.g.x + this.position.x,param1.g.y + this.position.y,param1.g2);
         buildRope1(param1.r1,param1.r1.x + this.position.x,param1.r1.y + this.position.y);
         buildRope2(param1.r2,param1.r2.x + this.position.x,param1.r2.y + this.position.y);
         _p1Pos = new Vec2(param1.p1.x,param1.p1.y);
         _p2Pos = new Vec2(param1.p2.x,param1.p2.y);
         pack();
      }
      
      private function pack() : void
      {
         var _loc2_:Vec2 = null;
         var _loc3_:Vec2 = null;
         var _loc1_:Vec2 = new Vec2(_rope1.position.x,_rope1.position.y - _rope1.bounds.height / 2);
         _loc2_ = _rope1.worldPointToLocal(_loc1_);
         _loc3_ = Physics.Ins.space.world.worldPointToLocal(_loc1_);
         var _loc6_:PivotJoint = new PivotJoint(_rope1,Physics.Ins.space.world,_loc2_,_loc3_);
         _loc6_.compound = _com;
         _loc6_.maxForce = 100;
         _loc6_.stiff = true;
         _loc1_ = new Vec2(_rope2.position.x,_rope2.position.y - _rope2.bounds.height / 2);
         _loc2_ = _rope2.worldPointToLocal(_loc1_);
         _loc3_ = Physics.Ins.space.world.worldPointToLocal(_loc1_);
         _loc6_ = new PivotJoint(_rope2,Physics.Ins.space.world,_loc2_,_loc3_);
         _loc6_.compound = _com;
         _loc6_.stiff = true;
         _loc6_.maxForce = 100;
         _loc1_ = _ground.localPointToWorld(_p1Pos);
         _loc2_ = _rope1.worldPointToLocal(_loc1_);
         _loc3_ = _ground.worldPointToLocal(_loc1_);
         var _loc4_:PivotJoint = new PivotJoint(_rope1,_ground,_loc2_,_loc3_);
         _loc4_.compound = _com;
         _loc4_.maxForce = 100;
         _loc4_.stiff = true;
         _loc1_ = _ground.localPointToWorld(_p2Pos);
         _loc2_ = _rope2.worldPointToLocal(_loc1_);
         _loc3_ = _ground.worldPointToLocal(_loc1_);
         var _loc5_:PivotJoint = new PivotJoint(_rope2,_ground,_loc2_,_loc3_);
         _loc5_.compound = _com;
         _loc5_.maxForce = 100;
         _loc5_.stiff = true;
         _piv1 = _loc4_;
         _piv2 = _loc5_;
      }
      
      override public function destory() : void
      {
         if(_piv1)
         {
            _com.constraints.remove(_piv1);
            _piv1 = null;
            _com.constraints.remove(_piv2);
            _piv2 = null;
         }
         super.destory();
      }
   }
}

