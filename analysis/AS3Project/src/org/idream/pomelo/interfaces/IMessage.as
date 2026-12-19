package org.idream.pomelo.interfaces
{
   import flash.utils.ByteArray;
   
   public interface IMessage
   {
      
      function encode(param1:uint, param2:String, param3:Object) : ByteArray;
      
      function decode(param1:ByteArray) : Object;
   }
}

