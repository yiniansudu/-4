package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   
   public class SetType extends ASN1Type
   {
      
      registerClassAlias("com.hurlant.util.asn1.SetType",SetType);
      
      public var childType:ASN1Type;
      
      public function SetType(param1:ASN1Type = null)
      {
         super(17);
         childType = param1;
      }
      
      override protected function fromDERContent(param1:ByteArray, param2:int) : *
      {
         var _loc4_:* = undefined;
         var _loc3_:Array = null;
         var _loc5_:int = int(param1.position);
         var _loc6_:int = param2;
         _loc3_ = [];
         while(_loc6_ > 0)
         {
            _loc4_ = childType.fromDER(param1,_loc6_);
            if(_loc4_ == null)
            {
               throw new Error("couldn\'t parse DER stream.");
            }
            _loc3_.push(_loc4_);
            _loc6_ = param2 - param1.position + _loc5_;
         }
         return _loc3_;
      }
   }
}

