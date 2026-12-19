package com.ywxgame.models.manager
{
   public class EventManager
   {
      
      public static const UPDATE_PET:String = "update pet";
      
      private static var content:Object = {};
      
      public function EventManager()
      {
         super();
      }
      
      public static function on(param1:String, param2:Function) : void
      {
         if(!content[param1])
         {
            content[param1] = [];
         }
         content[param1].push(param2);
      }
      
      public static function emit(param1:String, param2:Object = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = content[param1];
         if(_loc3_)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               if(param2 != null)
               {
                  _loc3_[_loc4_](param2);
               }
               else
               {
                  _loc3_[_loc4_]();
               }
               _loc4_++;
            }
         }
      }
      
      public static function off(param1:String, param2:Function) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Array = content[param1];
         if(_loc3_)
         {
            _loc4_ = _loc3_.indexOf(param2);
            if(_loc4_ >= 0)
            {
               _loc3_.splice(_loc4_,1);
            }
         }
      }
      
      public static function offSameEventName(param1:String) : void
      {
         content[param1] = null;
      }
   }
}

