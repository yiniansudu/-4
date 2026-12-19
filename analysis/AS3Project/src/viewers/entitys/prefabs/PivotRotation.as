package viewers.entitys.prefabs
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import models.configs.LevelConfigVO;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import modules.skywars.RigidBody;
   import nape.callbacks.InteractionCallback;
   import nape.constraint.PivotJoint;
   import nape.constraint.WeldJoint;
   import nape.geom.Vec2;
   import nape.phys.Material;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.component.AnimationMovieclip;
   
   public class PivotRotation extends WTrigger
   {
      
      private var mani:AnimationMovieclip;
      
      private var pivotPoint:Point;
      
      private var b2:RigidBody;
      
      private var b1:RigidBody;
      
      private var pivotJoin:PivotJoint;
      
      private var minx:Number;
      
      private var maxx:Number;
      
      private var minang:Number = 0;
      
      private var maxang:Number = 180;
      
      private var lastVelo:Vector2D;
      
      private var cd:int = 0;
      
      private var angDisAddVelo:int;
      
      public function PivotRotation(param1:ObjectVO)
      {
         this.display = new Sprite();
         super(param1);
      }
      
      override protected function init() : void
      {
         super.init();
         this.pivotPoint = new Point(this.objvo.properties.pivotX,this.objvo.properties.pivotY);
         SimpleTextLog.getIns().log2("this.pivotPoint=",this.pivotPoint);
         var _loc1_:Array = this.objvo.properties.groundRec.split(",");
         var _loc5_:Rectangle = new Rectangle(_loc1_[0],_loc1_[1],_loc1_[2],_loc1_[3]);
         var _loc8_:Vector2D = objvo.getCenter();
         b1 = new RigidBody("st",_loc8_);
         b1.addCircleCollider(4,0,0);
         b1.Awake();
         var _loc4_:Vector2D = _loc8_.clone();
         _loc4_.x = _loc4_.x + _loc5_.x;
         _loc4_.y += _loc5_.y;
         b2 = new RigidBody("dy",_loc4_);
         b2.addBoxCollider(0,0,_loc5_.width,_loc5_.height);
         b2.setSensor(false,1,-1);
         b2.collisionGroup = 2048;
         b2.collisionMask = -1;
         b2.body.cbTypes.add(CBTypes.groundType);
         var _loc7_:Material = Material.wood();
         b2.body.mass = 1000;
         b2.body.shapes.at(0).material = _loc7_;
         b2.Awake();
         var _loc10_:BodyUserData = b2.body.userData.data;
         _loc10_.group = "ground";
         b2.body.userData.data = _loc10_;
         _loc10_.gameObject = this;
         var _loc9_:Array = this.objvo.properties.velocity.split(",");
         var _loc2_:Vec2 = b1.body.position.copy();
         var _loc6_:Vec2 = b1.body.worldPointToLocal(_loc2_);
         var _loc3_:Vec2 = b2.body.worldPointToLocal(_loc2_);
         pivotJoin = new PivotJoint(b1.body,b2.body,_loc6_,_loc3_);
         pivotJoin.space = Physics.Ins.space;
         pivotJoin.damping = 0;
         pivotJoin.debugDraw = true;
         this.angDisAddVelo = this.objvo.properties.angDisAddVelo || 0;
         b2.body.applyImpulse(Vec2.weak(_loc9_[0],_loc9_[1]));
         draw();
      }
      
      private function createLeft(param1:Vec2, param2:Vector2D) : void
      {
         var _loc4_:RigidBody = new RigidBody("dy",param2);
         _loc4_.addBoxCollider(0,0,10,10);
         _loc4_.setSensor(false,1,-1);
         _loc4_.collisionGroup = 0;
         _loc4_.collisionMask = -1;
         _loc4_.Awake();
         var _loc6_:Vec2 = b1.body.worldPointToLocal(param1);
         var _loc5_:Vec2 = _loc4_.body.worldPointToLocal(param1);
         var _loc8_:PivotJoint = new PivotJoint(b1.body,_loc4_.body,_loc6_,_loc5_);
         _loc8_.space = Physics.Ins.space;
         _loc8_.damping = 0;
         _loc8_.debugDraw = true;
         var _loc3_:Vec2 = _loc4_.body.position.copy();
         var _loc7_:WeldJoint = new WeldJoint(_loc4_.body,b2.body,_loc4_.body.worldPointToLocal(_loc3_),b2.body.worldPointToLocal(_loc3_));
         _loc7_.space = Physics.Ins.space;
         _loc4_.body.applyImpulse(Vec2.weak(5000,0));
      }
      
      public function draw() : void
      {
         var _loc7_:LevelConfigVO = null;
         var _loc3_:String = null;
         var _loc4_:AssetItem = null;
         var _loc1_:Class = null;
         var _loc2_:Boolean = false;
         var _loc8_:ObjectVO = this.objvo;
         var _loc6_:String = _loc8_.properties.mcRender.split(".")[0];
         var _loc5_:String = _loc8_.properties.mcRender.split(".")[1];
         if(_loc6_ == "map")
         {
            _loc7_ = BattleModelManager.getIns().levelInfo;
            _loc3_ = _loc7_.mapURL;
            _loc3_ = AssetsURL.getMapURL(_loc3_) + ".swf";
            _loc4_ = AssetManager.getIns().getAsset(_loc3_);
            _loc1_ = _loc4_.loaderInfo.applicationDomain.getDefinition(_loc5_) as Class;
            _loc2_ = true;
            if(_loc8_.properties.hasOwnProperty("mcLoop"))
            {
               if(_loc8_.properties.mcLoop == "false")
               {
                  _loc2_ = false;
               }
            }
            mani = new AnimationMovieclip(_loc1_,_loc2_);
            this.display.addChild(mani.mc);
         }
      }
      
      public function handOnFloor(param1:InteractionCallback) : void
      {
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc4_:Array = null;
         super.advanceTime(param1);
         this.cd -= param1;
         if(mani)
         {
            mani.advanceTime(param1);
         }
         if(b2)
         {
            if(this.angDisAddVelo > 0)
            {
               _loc3_ = b2.Velocity;
               _loc2_ = b2.position.subtract(b1.position);
               if(lastVelo)
               {
                  if(_loc3_.x < 0 && lastVelo.x > 0)
                  {
                     minang = _loc2_.angle2;
                  }
                  if(_loc3_.x > 0 && lastVelo.x < 0)
                  {
                     maxang = _loc2_.angle2;
                  }
               }
               lastVelo = _loc3_.clone();
               if(maxang - minang < this.angDisAddVelo && this.cd <= 0)
               {
                  this.cd = 20000;
                  _loc4_ = this.objvo.properties.velocity.split(",");
                  b2.body.applyImpulse(Vec2.weak(_loc4_[0],_loc4_[1]));
               }
            }
            this.display.rotation = _loc2_.angle2 - 90;
         }
      }
   }
}

