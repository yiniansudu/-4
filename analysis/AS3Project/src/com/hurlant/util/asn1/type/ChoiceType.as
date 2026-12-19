package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   
   public class ChoiceType extends ASN1Type
   {
      
      registerClassAlias("com.hurlant.util.asn1.ChoiceType",ChoiceType);
      
      public var choices:Array;
      
      public function ChoiceType(param1:Array = null)
      {
         super(-2);
         choices = param1;
      }
      
      override public function fromDER(param1:ByteArray, param2:int) : *
      {
         var _loc8_:int = 0;
         var _loc6_:* = undefined;
         var _loc5_:ASN1Type = null;
         var _loc4_:* = undefined;
         var _loc3_:* = undefined;
         _loc8_ = 0;
         while(_loc8_ < choices.length)
         {
            _loc6_ = choices[_loc8_];
            for(var _loc7_:String in _loc6_)
            {
               _loc5_ = _loc6_[_loc7_];
               _loc4_ = _loc5_.fromDER(param1,param2);
               if(_loc4_ != null)
               {
                  _loc3_ = {};
                  _loc3_[_loc7_] = _loc4_;
                  return _loc3_;
               }
            }
            _loc8_++;
         }
         return null;
      }
   }
}

