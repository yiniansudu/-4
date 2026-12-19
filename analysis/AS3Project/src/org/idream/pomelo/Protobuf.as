package org.idream.pomelo
{
   import flash.utils.ByteArray;
   
   public class Protobuf
   {
      
      private static const TYPES:Object = {
         "uInt32":0,
         "sInt32":0,
         "int32":0,
         "double":1,
         "string":2,
         "message":2,
         "float":5
      };
      
      private static var _clients:Object = {};
      
      private static var _servers:Object = {};
      
      public function Protobuf()
      {
         super();
      }
      
      public static function init(param1:Object) : void
      {
         _clients = param1 && param1.client || {};
         _servers = param1 && param1.server || {};
      }
      
      public static function encode(param1:String, param2:Object) : ByteArray
      {
         var _loc3_:Object = _clients[param1];
         if(!_loc3_)
         {
            return null;
         }
         return encodeProtos(_loc3_,param2);
      }
      
      public static function decode(param1:String, param2:ByteArray) : Object
      {
         var _loc3_:Object = _servers[param1];
         if(!_loc3_)
         {
            return null;
         }
         return decodeProtos(_loc3_,param2);
      }
      
      private static function encodeProtos(param1:Object, param2:Object) : ByteArray
      {
         var _loc5_:Object = null;
         var _loc3_:ByteArray = new ByteArray();
         for(var _loc4_ in param2)
         {
            if(param1[_loc4_])
            {
               switch((_loc5_ = param1[_loc4_]).option)
               {
                  case "optional":
                  case "required":
                     _loc3_.writeBytes(encodeTag(_loc5_.type,_loc5_.tag));
                     encodeProp(param2[_loc4_],_loc5_.type,param1,_loc3_);
                     break;
                  case "repeated":
                     if(!!param2[_loc4_] && param2[_loc4_].length > 0)
                     {
                        encodeArray(param2[_loc4_],_loc5_,param1,_loc3_);
                     }
               }
            }
         }
         return _loc3_;
      }
      
      private static function decodeProtos(param1:Object, param2:ByteArray) : Object
      {
         var _loc4_:Object = null;
         var _loc3_:String = null;
         var _loc5_:Object = {};
         while(param2.bytesAvailable)
         {
            _loc4_ = getHead(param2);
            _loc3_ = param1.__tags[_loc4_.tag];
            switch(param1[_loc3_].option)
            {
               case "optional":
               case "required":
                  _loc5_[_loc3_] = decodeProp(param1[_loc3_].type,param1,param2);
                  break;
               case "repeated":
                  if(!_loc5_[_loc3_])
                  {
                     _loc5_[_loc3_] = [];
                  }
                  decodeArray(_loc5_[_loc3_],param1[_loc3_].type,param1,param2);
            }
         }
         return _loc5_;
      }
      
      private static function encodeTag(param1:int, param2:int) : ByteArray
      {
         var _loc3_:int = int(TYPES[param1] != undefined ? TYPES[param1] : 2);
         return encodeUInt32(param2 << 3 | _loc3_);
      }
      
      private static function getHead(param1:ByteArray) : Object
      {
         var _loc2_:uint = decodeUInt32(param1);
         return {
            "type":_loc2_ & 7,
            "tag":_loc2_ >> 3
         };
      }
      
      private static function encodeProp(param1:*, param2:String, param3:Object, param4:ByteArray) : void
      {
         var _loc6_:ByteArray = null;
         var _loc5_:ByteArray = null;
         var _loc8_:Object = null;
         var _loc7_:ByteArray = null;
         switch(param2)
         {
            case "uInt32":
               param4.writeBytes(encodeUInt32(param1));
               break;
            case "int32":
            case "sInt32":
               param4.writeBytes(encodeSInt32(param1));
               break;
            case "float":
               _loc6_ = new ByteArray();
               _loc6_.endian = "littleEndian";
               _loc6_.writeFloat(param1);
               param4.writeBytes(_loc6_);
               break;
            case "double":
               _loc5_ = new ByteArray();
               _loc5_.endian = "littleEndian";
               _loc5_.writeDouble(param1);
               param4.writeBytes(_loc5_);
               break;
            case "string":
               if(param1 == null)
               {
                  param1 = "";
               }
               param4.writeBytes(encodeUInt32(param1.length));
               param4.writeUTFBytes(param1);
               break;
            default:
               _loc8_ = param3.__messages[param2] || _clients["message " + param2];
               if(_loc8_)
               {
                  _loc7_ = encodeProtos(_loc8_,param1);
                  param4.writeBytes(encodeUInt32(_loc7_.length));
                  param4.writeBytes(_loc7_);
               }
         }
      }
      
      private static function decodeProp(param1:String, param2:Object, param3:ByteArray) : *
      {
         var _loc7_:ByteArray = null;
         var _loc8_:Number = NaN;
         var _loc5_:ByteArray = null;
         var _loc4_:uint = 0;
         var _loc10_:Object = null;
         var _loc6_:uint = 0;
         var _loc9_:ByteArray = null;
         switch(param1)
         {
            case "uInt32":
               return decodeUInt32(param3);
            case "int32":
            case "sInt32":
               break;
            case "float":
               _loc7_ = new ByteArray();
               param3.readBytes(_loc7_,0,4);
               _loc7_.endian = "littleEndian";
               _loc8_ = param3.readFloat();
               return _loc7_.readFloat();
            case "double":
               _loc5_ = new ByteArray();
               param3.readBytes(_loc5_,0,8);
               _loc5_.endian = "littleEndian";
               return _loc5_.readDouble();
            case "string":
               _loc4_ = decodeUInt32(param3);
               return param3.readUTFBytes(_loc4_);
            default:
               _loc10_ = param2 && (param2.__messages[param1] || _servers["message " + param1]);
               if(_loc10_)
               {
                  _loc6_ = decodeUInt32(param3);
                  if(_loc6_)
                  {
                     _loc9_ = new ByteArray();
                     param3.readBytes(_loc9_,0,_loc6_);
                  }
                  return _loc6_ ? decodeProtos(_loc10_,_loc9_) : false;
               }
               return;
         }
         return decodeSInt32(param3);
      }
      
      private static function encodeArray(param1:Array, param2:Object, param3:Object, param4:ByteArray) : void
      {
         var i:int;
         var j:int;
         var array:Array = param1;
         var proto:Object = param2;
         var protos:Object = param3;
         var buffer:ByteArray = param4;
         var isSimpleType:* = function(param1:String):Boolean
         {
            return param1 === "uInt32" || param1 === "sInt32" || param1 === "int32" || param1 === "uInt64" || param1 === "sInt64" || param1 === "float" || param1 === "double";
         };
         if(isSimpleType(proto.type))
         {
            buffer.writeBytes(encodeTag(proto.type,proto.tag));
            buffer.writeBytes(encodeUInt32(array.length));
            i = 0;
            while(i < array.length)
            {
               encodeProp(array[i],proto.type,protos,buffer);
               i = i + 1;
            }
         }
         else
         {
            j = 0;
            while(j < array.length)
            {
               buffer.writeBytes(encodeTag(proto.type,proto.tag));
               encodeProp(array[j],proto.type,protos,buffer);
               j = j + 1;
            }
         }
      }
      
      private static function decodeArray(param1:Array, param2:String, param3:Object, param4:ByteArray) : void
      {
         var length:uint;
         var i:int;
         var array:Array = param1;
         var type:String = param2;
         var protos:Object = param3;
         var buffer:ByteArray = param4;
         var isSimpleType:* = function(param1:String):Boolean
         {
            return param1 === "uInt32" || param1 === "sInt32" || param1 === "int32" || param1 === "uInt64" || param1 === "sInt64" || param1 === "float" || param1 === "double";
         };
         if(isSimpleType(type))
         {
            length = decodeUInt32(buffer);
            i = 0;
            while(i < length)
            {
               array.push(decodeProp(type,protos,buffer));
               i = i + 1;
            }
         }
         else
         {
            array.push(decodeProp(type,protos,buffer));
         }
      }
      
      private static function encodeUInt32(param1:int) : ByteArray
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ByteArray = new ByteArray();
         do
         {
            _loc4_ = param1 % 128;
            _loc3_ = Math.floor(param1 / 128);
            if(_loc3_ !== 0)
            {
               _loc4_ += 128;
            }
            _loc2_.writeByte(_loc4_);
            param1 = _loc3_;
         }
         while(param1 !== 0);
         return _loc2_;
      }
      
      private static function decodeUInt32(param1:ByteArray) : uint
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:uint = 0;
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            _loc3_ = int(param1.readUnsignedByte());
            _loc2_ += (_loc3_ & 0x7F) * Math.pow(2,7 * _loc4_);
            if(_loc3_ < 128)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return _loc2_;
      }
      
      private static function encodeSInt32(param1:int) : ByteArray
      {
         param1 = param1 < 0 ? Math.abs(param1) * 2 - 1 : param1 * 2;
         return encodeUInt32(param1);
      }
      
      private static function decodeSInt32(param1:ByteArray) : uint
      {
         var _loc3_:uint = decodeUInt32(param1);
         var _loc2_:int = _loc3_ % 2 === 1 ? -1 : 1;
         return uint((_loc3_ % 2 + _loc3_) / 2 * _loc2_);
      }
   }
}

