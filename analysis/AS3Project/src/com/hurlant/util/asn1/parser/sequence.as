package com.hurlant.util.asn1.parser
{
   import com.hurlant.util.asn1.type.ASN1Type;
   import com.hurlant.util.asn1.type.SequenceType;
   
   public function sequence(... rest) : ASN1Type
   {
      var _loc3_:int = 0;
      var _loc2_:Array = [];
      _loc3_ = 0;
      while(_loc3_ < rest.length)
      {
         _loc2_[_loc3_] = rest[_loc3_];
         _loc3_++;
      }
      return new SequenceType(_loc2_);
   }
}

