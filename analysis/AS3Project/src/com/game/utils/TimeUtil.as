package com.game.utils
{
   public class TimeUtil
   {
      
      public function TimeUtil()
      {
         super();
      }
      
      public static function toDate(param1:Date, param2:String = "-") : String
      {
         var _loc5_:Number = param1.getFullYear();
         var _loc4_:* = param1.getMonth() + 1;
         _loc4_ = bu0(_loc4_);
         var _loc3_:* = param1.getDate();
         _loc3_ = bu0(_loc3_);
         return _loc5_ + "-" + _loc4_ + "-" + _loc3_;
      }
      
      public static function toTime(param1:Date, param2:String = ":") : String
      {
         var _loc4_:* = param1.getHours();
         if(_loc4_ < 10)
         {
            _loc4_ = "0" + _loc4_;
         }
         var _loc3_:* = param1.getMinutes();
         if(_loc3_ < 10)
         {
            _loc3_ = "0" + _loc3_;
         }
         return _loc4_ + param2 + _loc3_;
      }
      
      public static function bu0(param1:*) : String
      {
         if(param1 < 10)
         {
            param1 = "0" + param1;
         }
         return param1;
      }
      
      public static function FormSecondToTime(param1:int, param2:String = ":") : String
      {
         var _loc3_:String = null;
         if(param1 <= 0)
         {
            return "00" + param2 + "00";
         }
         if(param1 % 60 == 0)
         {
            _loc3_ = bu0(int(param1 / 60)) + param2 + "00";
         }
         else
         {
            _loc3_ = bu0(int(param1 / 60)) + param2 + bu0(param1 % 60);
         }
         return _loc3_;
      }
      
      public static function getHour(param1:int) : int
      {
         var _loc2_:int = 0;
         return int(int(param1 / 60 / 60) % 24);
      }
      
      public static function getMin(param1:int) : int
      {
         var _loc2_:int = 0;
         return int(int(param1 / 60) % 60);
      }
      
      public static function getSec(param1:int) : int
      {
         var _loc2_:int = 0;
         return int(param1 % 60);
      }
      
      public function getCountDown(param1:Number) : String
      {
         if(param1 <= 0)
         {
            return "error";
         }
         var _loc7_:Number = param1 / 1000;
         var _loc2_:String = new String();
         var _loc3_:int = _loc7_ / 2592000;
         _loc7_ %= 2592000;
         if(_loc3_ > 0)
         {
            _loc2_ += _loc3_ + "月";
         }
         var _loc8_:int = _loc7_ / 604800;
         _loc7_ %= 604800;
         if(_loc8_ > 0)
         {
            _loc2_ += _loc8_ + "周";
         }
         var _loc5_:int = _loc7_ / 86400;
         _loc7_ %= 86400;
         if(_loc5_ > 0)
         {
            _loc2_ += _loc5_ + "天";
         }
         var _loc6_:int = _loc7_ / 3600;
         _loc7_ %= 3600;
         if(_loc6_ > 0)
         {
            _loc2_ += _loc6_ + "小时";
         }
         var _loc4_:int = _loc7_ / 60;
         _loc7_ %= 60;
         if(_loc4_ > 0)
         {
            _loc2_ += _loc4_ + "分钟";
         }
         if(Math.round(_loc7_) > 0)
         {
            _loc2_ += Math.round(_loc7_) + "秒";
         }
         return _loc2_;
      }
   }
}

