package com.game.utils
{
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   
   public class Singleton extends EventDispatcher
   {
      
      private static var _insDict:Dictionary = new Dictionary();
      
      public function Singleton()
      {
         super();
         var _loc1_:String = getQualifiedClassName(this);
         if(_insDict[_loc1_])
         {
            throw new Error("已实例化" + this);
         }
         _insDict[_loc1_] = this;
      }
      
      public static function getIns(param1:Class) : *
      {
         var _loc2_:String = getQualifiedClassName(param1);
         if(_insDict[_loc2_] == null)
         {
            _insDict[_loc2_] = new param1();
            return _insDict[_loc2_];
         }
         return _insDict[_loc2_];
      }
   }
}

