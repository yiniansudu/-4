package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   
   public class UTF8StringType extends StringType
   {
      
      registerClassAlias("com.hurlant.util.asn1.UTF8String",UTF8StringType);
      
      public function UTF8StringType(param1:int = 2147483647, param2:int = 0)
      {
         super(12,param1,param2);
      }
   }
}

