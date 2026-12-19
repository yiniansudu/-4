package com.wdcgame.steering
{
   import com.game.utils.Vector2D;
   import flash.display.Sprite;
   
   public class Circle extends Sprite
   {
      
      private var _radius:Number;
      
      private var _color:uint;
      
      private var _isOn:Boolean = false;
      
      public function Circle(param1:Number, param2:uint = 255)
      {
         super();
         _radius = param1;
         _color = param2;
         graphics.lineStyle(1,_color);
         graphics.beginFill(13421772,0.5);
         graphics.drawCircle(0,0,_radius);
         graphics.drawCircle(0,0,3);
         graphics.endFill();
      }
      
      public function get radius() : Number
      {
         return _radius;
      }
      
      public function get position() : Vector2D
      {
         return new Vector2D(x,y);
      }
      
      public function set position(param1:Vector2D) : void
      {
         x = param1.x;
         y = param1.y;
      }
      
      public function light() : void
      {
         if(!_isOn)
         {
            graphics.lineStyle(1,16711680);
            graphics.drawCircle(0,0,_radius);
         }
         _isOn = true;
      }
      
      public function off() : void
      {
         if(_isOn)
         {
            graphics.lineStyle(1,_color);
            graphics.drawCircle(0,0,_radius);
         }
         _isOn = false;
      }
   }
}

