package com.hurlant.util.asn1.type
{
   import flash.net.registerClassAlias;
   import flash.utils.ByteArray;
   
   public class SequenceType extends ASN1Type
   {
      
      registerClassAlias("com.hurlant.util.asn1.SequenceType",SequenceType);
      
      public var children:Array;
      
      public var childType:ASN1Type;
      
      public function SequenceType(param1:* = null)
      {
         super(16);
         if(param1 is Array)
         {
            children = param1 as Array;
         }
         else
         {
            childType = param1 as ASN1Type;
         }
      }
      
      override protected function fromDERContent(param1:ByteArray, param2:int) : *
      {
         var _loc5_:* = undefined;
         var _loc4_:* = undefined;
         var _loc11_:int = 0;
         var _loc10_:int = 0;
         var _loc3_:ASN1Type = null;
         var _loc9_:ByteArray = null;
         var _loc7_:int = int(param1.position);
         var _loc8_:int = param2;
         if(children != null)
         {
            _loc4_ = {};
            _loc11_ = 0;
            while(_loc11_ < children.length)
            {
               for(var _loc6_:String in children[_loc11_])
               {
                  _loc10_ = int(param1.position);
                  _loc8_ = param2 - _loc10_ + _loc7_;
                  _loc3_ = children[_loc11_][_loc6_];
                  _loc5_ = _loc3_.fromDER(param1,_loc8_);
                  if(_loc5_ == null)
                  {
                     if(!_loc3_.optional)
                     {
                        param1.position = _loc7_;
                        return null;
                     }
                  }
                  else
                  {
                     _loc4_[_loc6_] = _loc5_;
                     if(_loc3_.extract)
                     {
                        _loc9_ = new ByteArray();
                        _loc9_.writeBytes(param1,_loc10_,param1.position - _loc10_);
                        _loc4_[_loc6_ + "_bin"] = _loc9_;
                     }
                  }
               }
               _loc11_++;
            }
            return _loc4_;
         }
         _loc4_ = [];
         while(_loc8_ > 0)
         {
            _loc5_ = childType.fromDER(param1,_loc8_);
            if(_loc5_ == null)
            {
               throw new Error("couldn\'t parse DER stream.");
            }
            _loc4_.push(_loc5_);
            _loc8_ = param2 - param1.position + _loc7_;
         }
         return _loc4_;
      }
   }
}

