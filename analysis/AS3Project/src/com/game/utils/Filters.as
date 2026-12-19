package com.game.utils
{
   import flash.filters.ColorMatrixFilter;
   import flash.geom.ColorTransform;
   
   public class Filters
   {
      
      public static const grayFilter:ColorMatrixFilter = new ColorMatrixFilter([0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0.3086000084877014,0.6093999743461609,0.0820000022649765,0,0,0,0,0,1,0]);
      
      public function Filters()
      {
         super();
      }
      
      public static function getColorTransform(param1:uint, param2:Number = 0.6) : ColorTransform
      {
         var _loc4_:ColorTransform = new ColorTransform();
         _loc4_.color = param1;
         _loc4_.redMultiplier = _loc4_.greenMultiplier = _loc4_.blueMultiplier = 1 - param2;
         var _loc3_:Object = hexToArgb(param1);
         _loc4_.redOffset = _loc3_.red * param2;
         _loc4_.greenOffset = _loc3_.green * param2;
         _loc4_.blueOffset = _loc3_.blue * param2;
         return _loc4_;
      }
      
      public static function hexToArgb(param1:Number) : Object
      {
         var _loc2_:Object = {};
         _loc2_.alpha = param1 >> 24 & 0xFF;
         _loc2_.red = param1 >> 16 & 0xFF;
         _loc2_.green = param1 >> 8 & 0xFF;
         _loc2_.blue = param1 & 0xFF;
         return _loc2_;
      }
   }
}

