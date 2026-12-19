package utils
{
   public class ColorConst
   {
      
      public static const common:uint = 6233605;
      
      public static const stone:uint = 15553536;
      
      public static const recast:uint = 16723245;
      
      public static const white:uint = 16777215;
      
      public static const gray:uint = 7829367;
      
      public static const black:uint = 0;
      
      public static const red:uint = 16711680;
      
      public static const green:uint = 62470;
      
      public static const green2:uint = 30464;
      
      public static const special:uint = 16766976;
      
      public function ColorConst()
      {
         super();
      }
      
      public static function string(param1:uint) : String
      {
         return "#" + param1.toString(16);
      }
      
      public static function strings(param1:int = 2, param2:uint = 6233605) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param1)
         {
            _loc3_.push(string(param2));
            _loc4_++;
         }
         return _loc3_;
      }
   }
}

