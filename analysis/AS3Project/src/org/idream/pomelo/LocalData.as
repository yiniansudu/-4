package org.idream.pomelo
{
   import flash.events.NetStatusEvent;
   import devlocal.SessionStore;
   import flash.system.Security;
   import modules.utils.CreateComponent;
   
   public class LocalData
   {
      
      private var so:SessionStore;
      
      public function LocalData(param1:String)
      {
         super();
         so = SessionStore.getLocal(param1);
      }
      
      public function writeSo(param1:Object) : void
      {
         so.data.obj = param1;
         flushHandler();
      }
      
      private function flushHandler() : void
      {
         var _loc1_:String = null;
         try
         {
            _loc1_ = so.flush(1048576);
            if(_loc1_ == "pending")
            {
               so.addEventListener("netStatus",onStatus);
            }
            else if(_loc1_ == "flushed")
            {
            }
         }
         catch(error:Error)
         {
            Security.showSettings("localStorage");
         }
      }
      
      private function onStatus(param1:NetStatusEvent) : void
      {
         if(param1.info.code != "SharedObject.Flush.Success")
         {
            if(param1.info.code == "SharedObject.Flush.Failed")
            {
               CreateComponent.createAutoWarnBar("拒绝之后游戏会出现异常");
            }
         }
         so.removeEventListener("netStatus",onStatus);
      }
      
      public function readSo() : Object
      {
         return so.data.obj;
      }
      
      public function delSo() : void
      {
         so.data.obj = null;
      }
   }
}

