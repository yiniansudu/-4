package viewers.component
{
   import com.game.engine.nape.Rope;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import com.game.utils.Vector2D;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import models.managers.BattleModelManager;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import utils.CBTypes;
   import viewers.entitys.Entity;
   import viewers.entitys.others.RopeEntity;
   
   public class Roper extends Entity
   {
      
      private var bd:BitmapData;
      
      public function Roper()
      {
         super();
      }
      
      public function draw() : void
      {
         var _loc3_:String = properties.properties.assetLink;
         var _loc2_:String = AssetsURL.getMapURL(BattleModelManager.getIns().levelInfo.mapURL + ".swf");
         var _loc1_:Class = AssetManager.getIns().getClass(_loc2_,_loc3_);
         bd = new _loc1_();
         _display.addChild(new Bitmap(bd));
      }
      
      public function setFixedBodys(param1:Vector.<Body>) : void
      {
         var _loc6_:int = 0;
         var _loc5_:RopeEntity = null;
         var _loc2_:Body = null;
         var _loc4_:BodyUserData = null;
         var _loc3_:Rope = new Rope(param1[0].space,param1[0],param1[1],properties.properties.segN,properties.properties.segW,properties.properties.segH,properties.properties.segDis);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.bodyList.length)
         {
            _loc5_ = new RopeEntity(this.properties.properties.assetLink);
            _loc5_.position = new Vector2D();
            _loc2_ = _loc3_.bodyList.at(_loc6_);
            _loc4_ = new BodyUserData();
            _loc4_.group = "floor";
            _loc4_.entity = _loc5_;
            _loc2_.userData.data = _loc4_;
            _loc2_.shapes.at(0).filter.collisionGroup = 256;
            _loc2_.shapes.at(0).filter.collisionMask = 1 | 2 | 0x80 | 0x1000;
            _loc2_.shapes.at(0).material.density = properties.properties.density || 10;
            _loc2_.shapes.at(0).material.dynamicFriction = properties.properties.dynamicFriction || 1;
            _loc2_.shapes.at(0).material.staticFriction = properties.properties.staticFriction || 1;
            _loc2_.shapes.at(0).material.rollingFriction = properties.properties.rollingFriction || 1;
            _loc2_.cbTypes.add(CBTypes.floorCbType);
            _loc5_.setPhysicsBody(_loc2_);
            display.addChild(_loc4_.entity.display);
            _loc6_++;
         }
      }
   }
}

