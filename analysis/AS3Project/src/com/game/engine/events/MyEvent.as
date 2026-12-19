package com.game.engine.events
{
   import flash.events.Event;
   
   public class MyEvent extends Event
   {
      
      public var data:*;
      
      public function MyEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.data = param2;
      }
      
      override public function clone() : Event
      {
         return new MyEvent(type,data,bubbles,cancelable);
      }
   }
}

