package org.moon.utils
{
   import flash.utils.Dictionary;
   
   public class NameList
   {
      
      private static var _list:Dictionary = new Dictionary();
      
      private static var _param:Dictionary = new Dictionary();
      
      public function NameList()
      {
         super();
      }
      
      public static function add(param1:String, param2:String, param3:Object, param4:Object = null) : void
      {
         if(_list[param1] == null)
         {
            _list[param1] = new Dictionary();
            _param[param1] = new Dictionary();
         }
         _list[param1][param2] = param3;
         _param[param1][param2] = param4;
      }
      
      public static function get list() : Dictionary
      {
         return _list;
      }
      
      public static function get param() : Dictionary
      {
         return _param;
      }
   }
}

