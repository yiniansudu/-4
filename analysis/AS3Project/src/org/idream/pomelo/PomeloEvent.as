package org.idream.pomelo
{
   import flash.events.Event;
   
   public class PomeloEvent extends Event
   {
      
      public static const HANDSHAKE:String = "handshake";
      
      public static const KICKED:String = "kicked";
      
      public var message:Object;
      
      public function PomeloEvent(param1:String, param2:Object = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.message = param2;
      }
      
      override public function clone() : Event
      {
         return new PomeloEvent(type,message,bubbles,cancelable);
      }
   }
}

