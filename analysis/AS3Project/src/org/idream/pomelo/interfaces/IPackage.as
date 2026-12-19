package org.idream.pomelo.interfaces
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   
   public interface IPackage
   {
      
      function encode(param1:int, param2:ByteArray = null) : ByteArray;
      
      function decode(param1:IDataInput) : Object;
   }
}

