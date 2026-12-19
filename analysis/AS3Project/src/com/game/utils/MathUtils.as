package com.game.utils
{
   public class MathUtils
   {
      
      public function MathUtils()
      {
         super();
      }
      
      public static function decimal(param1:Number, param2:int) : Number
      {
         var _loc3_:int = Math.pow(10,param2);
         return Math.floor(param1 * _loc3_) / _loc3_;
      }
   }
}

