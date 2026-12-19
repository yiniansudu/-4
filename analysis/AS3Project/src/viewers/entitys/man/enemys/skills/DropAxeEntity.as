package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.display.BitmapSprite;
   import com.game.engine.textures.Texture;
   import com.game.utils.Vector2D;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import models.vo.BodyUserData;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import utils.CBTypes;
   import utils.Physics;
   import viewers.entitys.Entity;
   
   public class DropAxeEntity extends Entity
   {
      
      private var effName:String;
      
      private var _changed:Boolean;
      
      public function DropAxeEntity(param1:String)
      {
         super();
         this.effName = param1;
      }
      
      override public function initialization() : void
      {
         super.initialization();
      }
      
      public function start(param1:Vector2D) : void
      {
         var _loc4_:Vector.<Texture> = _assetDict["ac"][effName];
         _nowAnimation = new BitmapSprite(_loc4_);
         Sprite(this._display.getChildAt(0)).addChild(_nowAnimation);
         GameFrame.juggler.add(_nowAnimation);
         _nowAnimation.scaleX = _direction;
         var _loc3_:Rectangle = new Rectangle(param1.x,param1.y,100,199);
         var _loc2_:Body = new Body(BodyType.DYNAMIC,new Vec2(_loc3_.x,_loc3_.y));
         _loc2_.allowRotation = false;
         var _loc6_:Polygon = new Polygon(Polygon.box(_loc3_.width,_loc3_.height));
         _loc2_.shapes.add(_loc6_);
         _loc2_.space = Physics.Ins.space;
         _loc6_.filter.collisionGroup = 256;
         _loc6_.filter.collisionMask = 2048;
         _loc2_.cbTypes.add(CBTypes.floorCbType);
         var _loc5_:BodyUserData = new BodyUserData();
         _loc5_.group = "floor";
         _loc2_.userData.data = _loc5_;
         this.setPhysicsBody(_loc2_);
         this.position = param1.clone();
         this.updateDirection(this.direction);
         GameFrame.juggler.add(this);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(_changed)
         {
            return;
         }
         super.handOnFloor(param1);
         _changed = true;
         changeAsset();
      }
      
      private function changeAsset() : void
      {
         var _loc6_:int = 0;
         if(_nowAnimation)
         {
            _nowAnimation.destroy();
            _nowAnimation = null;
         }
         var _loc3_:Vector.<Texture> = _assetDict["ac"]["axeOnFloor"];
         _nowAnimation = new BitmapSprite(_loc3_);
         Sprite(this._display.getChildAt(0)).addChild(_nowAnimation);
         GameFrame.juggler.add(_nowAnimation);
         _nowAnimation.scaleX = _direction;
         _nowAnimation.x = -_loc3_[0].bd.width / 2;
         _nowAnimation.y = -_loc3_[0].bd.height / 2 - 30;
         if(this._body.space)
         {
            this._body.space.bodies.remove(this._body);
         }
         var _loc2_:Class = _assetDict["ac"]["axe"];
         var _loc5_:BitmapData = new _loc2_();
         var _loc1_:Body = Physics.Ins.createFromBD(_loc5_,this.position.x - _loc5_.width / 2,this.position.y - _loc5_.height / 2 + 10);
         _loc1_.cbTypes.add(CBTypes.floorCbType);
         _loc6_ = 0;
         while(_loc6_ < _loc1_.shapes.length)
         {
            _loc1_.shapes.at(_loc6_).filter.collisionGroup = 256;
            _loc1_.shapes.at(_loc6_).filter.collisionMask = 1 | 2 | 0x0800;
            _loc6_++;
         }
         var _loc4_:BodyUserData = new BodyUserData();
         _loc4_.group = "floor";
         _loc1_.userData.data = _loc4_;
         this.setPhysicsBody(_loc1_);
         _position.x = display.x = _loc1_.position.x;
         _position.y = display.y = _loc1_.position.y;
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         _position.x = display.x = _body.position.x;
         _position.y = display.y = _body.position.y;
      }
   }
}

