package org.idream.pomelo
{
   public class Routedic
   {
      
      private static var _ids:Object = {};
      
      private static var _names:Object = {};
      
      public function Routedic()
      {
         super();
      }
      
      public static function init(param1:Object) : void
      {
         _names = param1 || {};
         for(var _loc2_:String in _names)
         {
            _ids[_names[_loc2_]] = _loc2_;
         }
      }
      
      public static function getID(param1:String) : int
      {
         return _names[param1];
      }
      
      public static function getName(param1:int) : String
      {
         return _ids[param1];
      }
   }
}

