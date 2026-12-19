package viewers.entitys.others
{
   import com.game.engine.textures.Texture;
   import flash.display.BitmapData;
   import models.vo.BodyUserData;
   import nape.phys.Body;
   import nape.shape.Shape;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.entitys.Entity;
   
   public class FloorItemEntity extends Entity
   {
      
      private var ts:Vector.<Texture>;
      
      private var bd:BitmapData;
      
      public function FloorItemEntity(param1:Vector.<Texture>, param2:BitmapData)
      {
         this.bd = param2;
         this.ts = param1;
         super();
      }
      
      override public function initialization() : void
      {
         super.initialization();
         updateAnimation();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         param1 = Physics.Ins.createFromBD(bd,this.position.x - this.bd.width / 2,this.position.y - this.bd.height);
         param1.cbTypes.add(CBTypes.floorCbType);
         var _loc2_:BodyUserData = new BodyUserData();
         _loc2_.group = "floor";
         param1.userData.data = _loc2_;
         _position.x = display.x = param1.position.x;
         _position.y = display.y = param1.position.y + param1.bounds.height / 2;
         super.setPhysicsBody(param1);
      }
      
      public function setWhoOn(param1:int) : void
      {
         var _loc2_:Shape = _body.shapes.at(0);
         _loc2_.filter.collisionMask = param1;
      }
      
      override protected function getTextureByActionState(param1:int) : Vector.<Texture>
      {
         return ts;
      }
   }
}

