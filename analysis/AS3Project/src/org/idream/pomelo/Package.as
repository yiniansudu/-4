package org.idream.pomelo
{
   import flash.utils.ByteArray;
   import flash.utils.IDataInput;
   import org.idream.pomelo.interfaces.IPackage;
   
   public class Package implements IPackage
   {
      
      public static const TYPE_HANDSHAKE:int = 1;
      
      public static const TYPE_HANDSHAKE_ACK:int = 2;
      
      public static const TYPE_HEARTBEAT:int = 3;
      
      public static const TYPE_DATA:int = 4;
      
      public static const TYPE_KICK:int = 5;
      
      public function Package()
      {
         super();
      }
      
      public function encode(param1:int, param2:ByteArray = null) : ByteArray
      {
         var _loc4_:int = param2 ? param2.length : 0;
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeByte(param1 & 0xFF);
         _loc3_.writeByte(_loc4_ >> 16 & 0xFF);
         _loc3_.writeByte(_loc4_ >> 8 & 0xFF);
         _loc3_.writeByte(_loc4_ & 0xFF);
         if(param2)
         {
            _loc3_.writeBytes(param2,0,param2.length);
         }
         return _loc3_;
      }
      
      public function decode(param1:IDataInput) : Object
      {
         var _loc2_:ByteArray = null;
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc3_:int = (param1.readUnsignedByte() << 16 | param1.readUnsignedByte() << 8 | param1.readUnsignedByte()) >>> 0;
         if(param1.bytesAvailable >= _loc3_)
         {
            _loc2_ = new ByteArray();
            if(_loc3_)
            {
               param1.readBytes(_loc2_,0,_loc3_);
            }
         }
         else
         {
            trace("[Package] no enough length for current type:",_loc4_);
         }
         return {
            "type":_loc4_,
            "body":_loc2_,
            "length":_loc3_
         };
      }
   }
}

