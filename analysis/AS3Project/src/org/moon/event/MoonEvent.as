package org.moon.event
{
   import flash.events.EventDispatcher;
   
   public class MoonEvent extends EventDispatcher
   {
      
      public static const MOUSE_OVER:String = "event-over";
      
      public static const MOUSE_OUT:String = "event-out";
      
      public static const MOUSE_DOWN:String = "event-down";
      
      public static const MOUSE_UP:String = "event-up";
      
      public static const CLICK:String = "event-click";
      
      public static const CHANGE:String = "change";
      
      public static const COMPLETE:String = "complete";
      
      public static const UPDATE:String = "update";
      
      public static const CHANGE_ROLE:String = "change role";
      
      public static const ADD:String = "add";
      
      public static const REMOVE:String = "remove";
      
      public static const START:String = "start";
      
      public static const OVER:String = "over";
      
      public var currentTarget:Object;
      
      public var type:String;
      
      public var data:Object;
      
      public var dataType:Object;
      
      public function MoonEvent(param1:String = "", param2:Object = null, param3:Object = null)
      {
         super();
         this.type = param1;
         this.data = param2;
         this.currentTarget = param3;
      }
   }
}

