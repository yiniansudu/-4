package viewers.component
{
   import flash.display.Bitmap;
   import viewers.entitys.Entity;
   
   public class WeatherEntity extends Entity
   {
      
      public static const RAIN:String = "rain";
      
      public static const SNOW:String = "snow";
      
      public var SpeedX:Number;
      
      public var SpeedY:Number;
      
      private var maxX:int;
      
      private var maxY:int;
      
      private var bottomY:int;
      
      private var _time:int;
      
      private var dir:int = 1;
      
      private var na:String;
      
      public function WeatherEntity(param1:String)
      {
         super();
         this.na = param1;
         if(this.na == "snow")
         {
         }
      }
      
      public function setMaxSpeed(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:Bitmap = null;
         this.bottomY = param3;
         this.maxX = param1;
         if(param1 < 0)
         {
            dir = -1;
         }
         this.maxX = Math.abs(this.maxX);
         this.maxY = param2;
         var _loc5_:int = 0;
         while(_loc5_ < this.display.numChildren)
         {
            _loc4_ = this.display.getChildAt(_loc5_) as Bitmap;
            if(_loc4_)
            {
               if(this.na == "rain")
               {
                  _loc4_.width = Math.random() * 100 + 50;
               }
               else if(this.na == "snow")
               {
                  _loc4_.scaleX = _loc4_.scaleY = Math.random();
                  _loc4_.y = _loc4_.height / 2;
               }
               _loc4_.x = _loc4_.width / 2;
               break;
            }
            _loc5_++;
         }
         randomSpeed();
      }
      
      private function randomSpeed() : void
      {
         var _loc1_:Number = 60 + 10 * Math.random();
         var _loc3_:Number = _loc1_ / 180 * 3.141592653589793;
         var _loc2_:Number = Math.random() * maxX / 2 + maxX;
         SpeedX = Math.cos(_loc3_) * _loc2_;
         SpeedX *= this.dir;
         SpeedY = Math.sin(_loc3_) * _loc2_;
         if(_loc2_ == 0 && maxY != 0)
         {
            SpeedY = Math.random() * maxY;
         }
         this.display.rotation = _loc1_ * this.dir;
         this.display.alpha = Math.random() + 0.2;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         this.display.x += SpeedX;
         this.display.y += SpeedY;
         if(this.display.y >= bottomY)
         {
            reStart();
         }
         if(_time > 0)
         {
            _time -= param1;
         }
         if(_time < 0 && _time > -999)
         {
            destory();
         }
      }
      
      private function reStart() : void
      {
         randomSpeed();
         this.display.y = -100;
         this.display.x = -300 + Math.random() * (940 + 300);
      }
      
      public function setTime(param1:int) : void
      {
         _time = param1;
      }
   }
}

