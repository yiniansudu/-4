package com.game.utils
{
   import flash.utils.describeType;
   
   public class DescribeClass
   {
      
      public function DescribeClass()
      {
         super();
      }
      
      public static function describe(param1:*) : Object
      {
         var _loc5_:int = 0;
         var _loc2_:String = null;
         var _loc3_:XML = describeType(param1);
         var _loc4_:XMLList = _loc3_.accessor;
         param1 = {};
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length())
         {
            _loc2_ = _loc4_[_loc5_].attribute("name");
            param1[_loc2_] = null;
            _loc5_++;
         }
         return param1;
      }
      
      public static function describe_flash(param1:*) : Object
      {
         var _loc6_:int = 0;
         var _loc2_:String = null;
         var _loc5_:String = null;
         var _loc3_:XML = describeType(param1);
         var _loc4_:XMLList = _loc3_.variable;
         param1 = {};
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length())
         {
            _loc2_ = _loc4_[_loc6_].attribute("name");
            _loc5_ = _loc4_[_loc6_].attribute("type");
            param1[_loc2_] = _loc5_;
            _loc6_++;
         }
         return param1;
      }
   }
}

