package org.moon.basic
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.text.TextField;
   
   public class BasicUI extends BasicContent
   {
      
      public function BasicUI()
      {
         super();
      }
      
      public static function get randomColor() : uint
      {
         return Math.random() * 16777215;
      }
      
      public static function getRect(param1:Number, param2:Number, param3:Number = 0, param4:Number = 0, param5:Number = 0, param6:Number = 0) : Sprite
      {
         var _loc7_:Sprite = new Sprite();
         _loc7_.alpha = param6;
         _loc7_.graphics.beginFill(param3);
         _loc7_.graphics.drawRect(param4,param5,param1,param2);
         _loc7_.graphics.endFill();
         return _loc7_;
      }
      
      public static function getRectAndX(param1:Number, param2:Number, param3:Number = 0, param4:Number = 0, param5:Number = 0) : Sprite
      {
         var _loc6_:Sprite = getRect(param1,param2,param3,param4,param5);
         var _loc8_:Sprite = new Sprite();
         _loc8_.graphics.lineStyle(0.1);
         _loc8_.graphics.moveTo(0,0);
         _loc8_.graphics.lineTo(param1,param2);
         var _loc7_:Sprite = new Sprite();
         _loc7_.graphics.lineStyle(0.1);
         _loc7_.graphics.moveTo(param1,0);
         _loc7_.graphics.lineTo(0,param2);
         _loc6_.addChild(_loc8_);
         _loc6_.addChild(_loc7_);
         return _loc6_;
      }
      
      public static function getRoundRect(param1:Number, param2:Number, param3:Number = 0, param4:Number = 5, param5:Number = 5, param6:Number = 0, param7:Number = 0) : Sprite
      {
         var _loc8_:Sprite = new Sprite();
         _loc8_.graphics.beginFill(param3);
         _loc8_.graphics.drawRoundRect(param6,param7,param1,param2,param4,param5);
         _loc8_.graphics.endFill();
         return _loc8_;
      }
      
      public static function getCircle(param1:Number, param2:Number = 0, param3:Number = 0, param4:Number = 0) : Sprite
      {
         var _loc5_:Sprite = new Sprite();
         _loc5_.graphics.beginFill(param2);
         _loc5_.graphics.drawCircle(param3,param4,param1);
         _loc5_.graphics.endFill();
         return _loc5_;
      }
      
      public static function getPolygon(param1:int = 3, param2:Number = 10, param3:uint = 0, param4:Number = 0) : Sprite
      {
         var _loc8_:int = 0;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Sprite = new Sprite();
         _loc7_.rotation = param4;
         _loc7_.graphics.beginFill(param3);
         _loc8_ = 0;
         while(_loc8_ <= param1)
         {
            _loc5_ = Math.cos(_loc8_ * (360 / param1) * 3.141592653589793 / 180) * param2;
            _loc6_ = Math.sin(_loc8_ * (360 / param1) * 3.141592653589793 / 180) * param2;
            if(_loc8_ == 0)
            {
               _loc7_.graphics.moveTo(_loc5_,_loc6_);
            }
            else
            {
               _loc7_.graphics.lineTo(_loc5_,_loc6_);
            }
            _loc8_++;
         }
         _loc7_.graphics.endFill();
         return _loc7_;
      }
      
      public static function getArrowRoundRect(param1:Number, param2:Number, param3:uint, param4:uint = 0, param5:Number = 0) : Sprite
      {
         var _loc6_:Sprite = new Sprite();
         _loc6_.addChild(getRoundRect(param1,param2,param3));
         var _loc7_:Sprite = getPolygon(3,param1 / 3,param4,30 + param5);
         _loc7_.x = _loc6_.width >> 1;
         _loc7_.y = _loc6_.height >> 1;
         _loc6_.addChild(_loc7_);
         return _loc6_;
      }
      
      public static function getScrollLineBar(param1:Number, param2:Number, param3:uint) : Sprite
      {
         var _loc7_:int = 0;
         var _loc6_:Sprite = null;
         var _loc5_:Sprite = new Sprite();
         var _loc4_:Number = param2 / 3;
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc6_ = getRect(param1,1,param3,0,_loc7_ * _loc4_);
            _loc5_.addChild(_loc6_);
            _loc7_++;
         }
         return _loc5_;
      }
      
      public static function getAddRoundRect(param1:Number, param2:Number, param3:uint) : Sprite
      {
         var _loc4_:Sprite = new Sprite();
         _loc4_.addChild(getRoundRect(param1,param2,param3));
         var _loc5_:Sprite = getRect(param1 / 2,2,0,param1 / 4,param2 / 2 - 1);
         var _loc6_:Sprite = getRect(2,param2 / 2,0,param1 / 2 - 1,param2 / 4);
         _loc4_.addChild(_loc5_);
         _loc4_.addChild(_loc6_);
         return _loc4_;
      }
      
      public static function getRemoveRoundRect(param1:Number, param2:Number, param3:uint) : Sprite
      {
         var _loc4_:Sprite = new Sprite();
         _loc4_.addChild(getRoundRect(param1,param2,param3));
         var _loc5_:Sprite = getRect(param1 / 2,2,0,param1 / 4,param2 / 2 - 1);
         _loc4_.addChild(_loc5_);
         return _loc4_;
      }
      
      public static function getRoundRectText(param1:Number, param2:Number, param3:uint, param4:String = "click") : Sprite
      {
         var _loc6_:Sprite = new Sprite();
         _loc6_.addChild(getRoundRect(param1,param2,param3));
         var _loc5_:TextField = new TextField();
         _loc5_.autoSize = "center";
         _loc5_.text = param4;
         _loc5_.x = _loc6_.width - _loc5_.width >> 1;
         _loc5_.y = _loc6_.height - _loc5_.height >> 1;
         _loc6_.addChild(_loc5_);
         return _loc6_;
      }
      
      public static function getBitmapData(param1:Sprite) : BitmapData
      {
         var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,0);
         _loc2_.draw(param1);
         return _loc2_;
      }
   }
}

