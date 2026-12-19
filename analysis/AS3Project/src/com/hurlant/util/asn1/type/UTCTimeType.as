package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   
   public class UTCTimeType extends ASN1Type
   {
      
      registerClassAlias("com.hurlant.util.asn1.UTCTime",UTCTimeType);
      
      public function UTCTimeType()
      {
         super(23);
      }
      
      override protected function fromDERContent(param1:ByteArray, param2:int) : *
      {
         var _loc4_:String = param1.readMultiByte(param2,"US-ASCII");
         var _loc6_:uint = parseInt(_loc4_.substr(0,2));
         if(_loc6_ < 50)
         {
            _loc6_ += 2000;
         }
         else
         {
            _loc6_ += 1900;
         }
         var _loc5_:uint = parseInt(_loc4_.substr(2,2));
         var _loc8_:uint = parseInt(_loc4_.substr(4,2));
         var _loc7_:uint = parseInt(_loc4_.substr(6,2));
         var _loc3_:uint = parseInt(_loc4_.substr(8,2));
         return new Date(_loc6_,_loc5_ - 1,_loc8_,_loc7_,_loc3_);
      }
   }
}

