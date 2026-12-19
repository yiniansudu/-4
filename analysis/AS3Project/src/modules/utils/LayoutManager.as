package modules.utils
{
   import flash.display.DisplayObject;
   
   public class LayoutManager
   {
      
      public function LayoutManager()
      {
         super();
      }
      
      public static function displayRankPart(param1:Array, param2:Array, param3:Array = null, param4:int = 1) : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc10_:int = 0;
         var _loc9_:DisplayObject = null;
         var _loc11_:int = 0;
         _loc10_ = int(param2[0]);
         _loc6_ = int(param2[1]);
         _loc5_ = Number(param2[2]);
         _loc7_ = Number(param2[3]);
         _loc13_ = Number(param2[4]);
         _loc12_ = Number(param2[5]);
         _loc11_ = 0;
         while(_loc11_ < _loc10_)
         {
            _loc9_ = param1[_loc11_];
            _loc9_.x = _loc13_ + int(_loc11_ % _loc6_) * (_loc9_.width + _loc5_) * param4;
            _loc9_.y = _loc12_ + int(_loc11_ / _loc6_) * (_loc9_.height + _loc7_) * param4;
            _loc11_++;
         }
         if(param3)
         {
            _loc8_ = int(param3[0]);
            _loc6_ = int(param3[1]);
            _loc5_ = Number(param3[2]);
            _loc7_ = Number(param3[3]);
            _loc13_ = Number(param3[4]);
            _loc12_ = Number(param3[5]);
            _loc11_ = 0;
            while(_loc11_ < _loc8_)
            {
               _loc9_ = param1[_loc11_ + _loc10_];
               _loc9_.x = _loc13_ + int(_loc11_ % _loc6_) * (_loc9_.width + _loc5_) * param4;
               _loc9_.y = _loc12_ + int(_loc11_ / _loc6_) * (_loc9_.height + _loc7_) * param4;
               _loc11_++;
            }
         }
      }
      
      public static function displayCircle(param1:Array, param2:Number, param3:Number, param4:Number, param5:Number = 6.283185307179586, param6:Number = 0, param7:Number = 0, param8:Number = 0, param9:Number = 0, param10:Number = 0) : void
      {
         var _loc12_:DisplayObject = null;
         var _loc13_:int = 0;
         var _loc11_:int = int(param1.length);
         var _loc14_:Number = param5 / _loc11_;
         if(param5 < 2 * 3.141592653589793)
         {
            _loc14_ = param5 / (_loc11_ - 1);
         }
         _loc13_ = 0;
         while(_loc13_ < _loc11_)
         {
            _loc12_ = param1[_loc13_];
            _loc12_.x = param2 + Math.cos(_loc14_ * _loc13_ - param6) * (param4 + param9) + param7;
            _loc12_.y = param3 + Math.sin(_loc14_ * _loc13_ - param6) * (param4 + param10) + param8;
            _loc13_++;
         }
      }
   }
}

