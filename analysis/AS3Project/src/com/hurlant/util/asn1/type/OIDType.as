package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   
   public class OIDType extends ASN1Type
   {
      
      registerClassAlias("com.hurlant.util.asn1.OIDType",OIDType);
      
      public var oid:String = null;
      
      public function OIDType(param1:String = null)
      {
         super(6);
         oid = param1;
      }
      
      public function toString() : String
      {
         return oid;
      }
      
      override protected function fromDERContent(param1:ByteArray, param2:int) : *
      {
         var _loc5_:Boolean = false;
         var _loc7_:int = int(param1.position);
         var _loc8_:uint = param1.readUnsignedByte();
         var _loc9_:int = param2 - 1;
         var _loc6_:Array = [];
         _loc6_.push(uint(_loc8_ / 40));
         _loc6_.push(uint(_loc8_ % 40));
         var _loc3_:uint = 0;
         while(_loc9_-- > 0)
         {
            _loc8_ = param1.readUnsignedByte();
            _loc5_ = (_loc8_ & 0x80) == 0;
            _loc8_ &= 127;
            _loc3_ = _loc3_ * 128 + _loc8_;
            if(_loc5_)
            {
               _loc6_.push(_loc3_);
               _loc3_ = 0;
            }
         }
         var _loc4_:String = _loc6_.join(".");
         if(oid != null)
         {
            if(oid == _loc4_)
            {
               return this.clone();
            }
            param1.position = _loc7_;
            return null;
         }
         return new OIDType(_loc4_);
      }
   }
}

