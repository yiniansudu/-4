package modules.utils
{
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import nape.callbacks.CbEvent;
   import nape.callbacks.CbType;
   import nape.callbacks.InteractionCallback;
   import nape.callbacks.InteractionListener;
   import nape.callbacks.InteractionType;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.phys.Material;
   import nape.shape.Circle;
   import nape.shape.Polygon;
   import nape.space.Space;
   import nape.util.ShapeDebug;
   
   public class NapeWorld
   {
      
      public var canvas:DisplayObjectContainer;
      
      public var world:Space;
      
      public var debug:ShapeDebug;
      
      public var hitCbType:CbType = new CbType();
      
      public var hitBeginCallBack:Function;
      
      public function NapeWorld()
      {
         super();
      }
      
      public function createWorld(param1:Number = 0, param2:Number = 0) : Space
      {
         world = new Space(new Vec2(param1,param2));
         world.listeners.add(new InteractionListener(CbEvent.BEGIN,InteractionType.COLLISION,hitCbType,hitCbType,onHitBegin));
         return world;
      }
      
      public function onHitBegin(param1:InteractionCallback) : void
      {
         if(Boolean(hitBeginCallBack))
         {
            hitBeginCallBack(param1);
         }
      }
      
      public function updateWorld(param1:Boolean = true) : void
      {
         var _loc4_:int = 0;
         var _loc2_:Body = null;
         var _loc3_:Sprite = null;
         world.step(0.016666666666666666);
         if(param1)
         {
            debug.clear();
            debug.draw(world);
            debug.flush();
         }
         _loc4_ = 0;
         while(_loc4_ < world.liveBodies.length)
         {
            _loc2_ = world.liveBodies.at(_loc4_);
            _loc3_ = _loc2_.userData.graphic;
            if(_loc3_)
            {
               _loc3_.x = _loc2_.position.x;
               _loc3_.y = _loc2_.position.y;
               _loc3_.rotation = _loc2_.rotation * 180 / 3.141592653589793 % 360;
            }
            _loc4_++;
         }
      }
      
      public function createDebugDraw(param1:int, param2:int) : ShapeDebug
      {
         debug = new ShapeDebug(param1,param2);
         canvas.addChild(debug.display);
         return debug;
      }
      
      public function createWall() : void
      {
         createRect(canvas.width / 2,canvas.y,canvas.width,10,true);
         createRect(canvas.width / 2,canvas.height,canvas.width,10,true);
         createRect(0,canvas.height / 2,10,canvas.height,true);
         createRect(canvas.width,canvas.height / 2,10,canvas.height,true);
      }
      
      public function createRect(param1:int, param2:int, param3:int, param4:int, param5:Boolean = true, param6:Number = 0, param7:Sprite = null) : Body
      {
         var _loc8_:Body = null;
         if(param5)
         {
            _loc8_ = new Body(BodyType.STATIC,new Vec2(param1,param2));
         }
         else
         {
            _loc8_ = new Body(BodyType.DYNAMIC,new Vec2(param1,param2));
         }
         if(param7)
         {
            canvas.addChild(param7);
            param7.x = param1;
            param7.y = param2;
            _loc8_.userData.graphic = param7;
         }
         var _loc9_:Polygon = new Polygon(Polygon.box(param3,param4),Material.glass());
         _loc9_.material.elasticity = 0;
         _loc9_.rotate(param6);
         _loc8_.shapes.push(_loc9_);
         _loc8_.space = world;
         return _loc8_;
      }
      
      public function createCircle(param1:int, param2:int, param3:int, param4:Boolean = true, param5:Number = 0, param6:Sprite = null) : Body
      {
         var _loc7_:Body = null;
         if(param4)
         {
            _loc7_ = new Body(BodyType.STATIC,new Vec2(param1,param2));
         }
         else
         {
            _loc7_ = new Body(BodyType.DYNAMIC,new Vec2(param1,param2));
         }
         if(param6)
         {
            canvas.addChild(param6);
            param6.x = param1;
            param6.y = param2;
            _loc7_.userData.graphic = param6;
         }
         var _loc8_:Circle = new Circle(param3,null,Material.glass());
         _loc8_.material.elasticity = 0;
         _loc8_.rotate(param5);
         _loc7_.shapes.push(_loc8_);
         _loc7_.space = world;
         return _loc7_;
      }
      
      public function dispose() : void
      {
         while(world.bodies.length > 0)
         {
            world.bodies.remove(world.bodies.at(0));
         }
         while(canvas.numChildren > 0)
         {
            canvas.removeChildAt(0);
         }
         world.clear();
         world = null;
         canvas = null;
         debug = null;
      }
   }
}

