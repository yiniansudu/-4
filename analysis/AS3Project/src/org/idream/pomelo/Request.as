package org.idream.pomelo
{
   public class Request
   {
      
      private static var reqId:int = 0;
      
      public var id:int;
      
      public var route:String;
      
      public var callback:Function;
      
      public function Request(param1:String, param2:Function = null)
      {
         super();
         this.id = ++reqId;
         this.route = param1;
         this.callback = param2;
      }
   }
}

