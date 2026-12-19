package org.idream.pomelo
{
   import flash.utils.ByteArray;
   import org.idream.pomelo.interfaces.IMessage;
   
   public class Message implements IMessage
   {
      
      public static const MSG_FLAG_BYTES:int = 1;
      
      public static const MSG_ROUTE_CODE_BYTES:int = 2;
      
      public static const MSG_ID_MAX_BYTES:int = 5;
      
      public static const MSG_ROUTE_LEN_BYTES:int = 1;
      
      public static const MSG_ROUTE_CODE_MAX:int = 65535;
      
      public static const MSG_COMPRESS_ROUTE_MASK:int = 1;
      
      public static const MSG_TYPE_MASK:int = 7;
      
      public static const TYPE_REQUEST:int = 0;
      
      public static const TYPE_NOTIFY:int = 1;
      
      public static const TYPE_RESPONSE:int = 2;
      
      public static const TYPE_PUSH:int = 3;
      
      public function Message()
      {
         super();
      }
      
      public function encode(param1:uint, param2:String, param3:Object) : ByteArray
      {
         var _loc8_:int = 0;
         var _loc7_:Number = NaN;
         var _loc4_:ByteArray = new ByteArray();
         var _loc9_:int = param1 ? 0 : 1;
         var _loc6_:ByteArray = Protobuf.encode(param2,param3) || Protocol.strencode(JSON.stringify(param3));
         var _loc5_:* = Routedic.getID(param2) || param2;
         _loc4_.writeByte(_loc9_ << 1 | (_loc5_ is String ? 0 : 1));
         if(param1)
         {
            do
            {
               _loc8_ = param1 % 128;
               _loc7_ = Math.floor(param1 / 128);
               if(_loc7_ != 0)
               {
                  _loc8_ += 128;
               }
               _loc4_.writeByte(_loc8_);
               param1 = _loc7_;
            }
            while(param1 != 0);
         }
         if(_loc5_)
         {
            if(_loc5_ is String)
            {
               _loc4_.writeByte(_loc5_.length & 0xFF);
               _loc4_.writeUTFBytes(_loc5_);
            }
            else
            {
               _loc4_.writeByte(_loc5_ >> 8 & 0xFF);
               _loc4_.writeByte(_loc5_ & 0xFF);
            }
         }
         if(_loc6_)
         {
            _loc4_.writeBytes(_loc6_);
         }
         return _loc4_;
      }
      
      public function decode(param1:ByteArray) : Object
      {
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:* = undefined;
         var _loc7_:int = 0;
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc6_:int = _loc4_ & 1;
         var _loc9_:int = _loc4_ >> 1 & 7;
         var _loc2_:int = 0;
         if(_loc9_ === 0 || _loc9_ === 2)
         {
            _loc10_ = 0;
            do
            {
               _loc8_ = int(param1.readUnsignedByte());
               _loc2_ += (_loc8_ & 0x7F) * Math.pow(2,7 * _loc10_);
               _loc10_++;
            }
            while(_loc8_ >= 128);
         }
         if(_loc9_ === 0 || _loc9_ === 1 || _loc9_ === 3)
         {
            if(_loc6_)
            {
               _loc5_ = param1.readUnsignedShort();
            }
            else
            {
               _loc7_ = int(param1.readUnsignedByte());
               _loc5_ = _loc7_ ? param1.readUTFBytes(_loc7_) : "";
            }
         }
         else if(_loc9_ === 2)
         {
            _loc5_ = Pomelo.requests[_loc2_].route;
         }
         if(!_loc2_ && !(_loc5_ is String))
         {
            _loc5_ = Routedic.getName(_loc5_);
         }
         var _loc3_:Object = Protobuf.decode(_loc5_,param1) || JSON.parse(Protocol.strdecode(param1));
         return {
            "id":_loc2_,
            "type":_loc9_,
            "route":_loc5_,
            "body":_loc3_
         };
      }
   }
}

