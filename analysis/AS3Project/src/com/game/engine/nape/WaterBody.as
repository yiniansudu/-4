package com.game.engine.nape
{
   import com.game.engine.tile.model.ObjectVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import nape.phys.BodyType;
   import nape.shape.Polygon;
   import utils.Physics;
   
   public class WaterBody
   {
      
      private var _bod:Body;
      
      public var objectVo:ObjectVO;
      
      private var _active:Boolean;
      
      public function WaterBody(param1:int, param2:int, param3:int, param4:int, param5:Number, param6:Number, param7:Number = 100)
      {
         super();
         _bod = new Body(BodyType.STATIC,new Vec2(param1,param2));
         _bod.allowRotation = false;
         var _loc8_:Polygon = new Polygon(Polygon.box(param3,param4));
         _bod.shapes.add(_loc8_);
         _loc8_.filter.collisionMask = 0;
         _loc8_.fluidEnabled = true;
         _loc8_.fluidProperties.density = param5;
         _loc8_.fluidProperties.viscosity = param6;
         _loc8_.fluidProperties.gravity = new Vec2(0,param7);
      }
      
      public function getBody() : Body
      {
         return _bod;
      }
      
      public function get active() : Boolean
      {
         return _active;
      }
      
      public function set active(param1:Boolean) : void
      {
         _active = param1;
         if(this._bod)
         {
            if(param1 && !this._bod.space)
            {
               this._bod.space = Physics.Ins.space;
            }
            else if(!param1)
            {
               this._bod.space = null;
            }
         }
      }
   }
}

