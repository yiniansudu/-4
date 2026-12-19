package com.game.ui
{
   public class KeyVO
   {
      
      private static var _pool:Array = [];
      
      public var name:String;
      
      public var current:int;
      
      public var last:int;
      
      public function KeyVO(param1:String, param2:int, param3:int)
      {
         super();
         this.name = param1;
         this.current = param2;
         this.last = param3;
      }
      
      public static function Get() : KeyVO
      {
         if(_pool.length > 0)
         {
            return _pool.shift();
         }
         return new KeyVO("",-1,-1);
      }
   }
}

