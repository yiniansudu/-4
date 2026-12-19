package org.idream.pomelo
{
   import flash.utils.ByteArray;
   
   public class Protocol
   {
      
      public function Protocol()
      {
         super();
      }
      
      public static function strencode(param1:String) : ByteArray
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.length = param1.length;
         _loc2_.writeUTFBytes(param1);
         return _loc2_;
      }
      
      public static function strdecode(param1:ByteArray) : String
      {
         return param1.readUTFBytes(param1.bytesAvailable);
      }
   }
}

