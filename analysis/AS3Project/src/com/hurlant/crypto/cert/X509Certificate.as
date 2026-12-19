package com.hurlant.crypto.cert
{
   import com.hurlant.crypto.hash.IHash;
   import com.hurlant.crypto.hash.MD2;
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.crypto.hash.SHA1;
   import com.hurlant.crypto.rsa.RSAKey;
   import com.hurlant.util.ArrayUtil;
   import com.hurlant.util.Base64;
   import com.hurlant.util.der.ByteString;
   import com.hurlant.util.der.DER;
   import com.hurlant.util.der.ObjectIdentifier;
   import com.hurlant.util.der.PEM;
   import com.hurlant.util.der.Sequence;
   import com.hurlant.util.der.Type2;
   import com.hurlant.util.der.Type3;
   import flash.utils.ByteArray;
   import flash.utils.getTimer;
   
   public class X509Certificate
   {
      
      private var _loaded:Boolean;
      
      private var _param:*;
      
      private var _obj2:Object;
      
      public function X509Certificate(param1:*)
      {
         super();
         _loaded = false;
         _param = param1;
      }
      
      private function load() : void
      {
         var _loc2_:ByteArray = null;
         var _loc1_:int = 0;
         if(_loaded)
         {
            return;
         }
         var _loc3_:* = _param;
         if(_loc3_ is String)
         {
            _loc2_ = PEM.readCertIntoArray(_loc3_ as String);
         }
         else if(_loc3_ is ByteArray)
         {
            _loc2_ = _loc3_;
         }
         if(_loc2_ != null)
         {
            _loc1_ = getTimer();
            _loc1_ = getTimer();
            _obj2 = Type2.Certificate.fromDER(_loc2_,_loc2_.length);
            trace("Type 2 method: " + (getTimer() - _loc1_) + "ms");
            _loaded = true;
            return;
         }
         throw new Error("Invalid x509 Certificate parameter: " + _loc3_);
      }
      
      public function isSigned(param1:X509CertificateCollection, param2:X509CertificateCollection, param3:Date = null) : Boolean
      {
         load();
         if(param3 == null)
         {
            param3 = new Date();
         }
         var _loc4_:Date = getNotBefore();
         var _loc8_:Date = getNotAfter();
         if(param3.getTime() < _loc4_.getTime())
         {
            return false;
         }
         if(param3.getTime() > _loc8_.getTime())
         {
            return false;
         }
         var _loc5_:String = getIssuerPrincipal();
         var _loc6_:X509Certificate = param2.getCertificate(_loc5_);
         var _loc7_:Boolean = false;
         if(_loc6_ == null)
         {
            _loc6_ = param1.getCertificate(_loc5_);
            if(_loc6_ == null)
            {
               return false;
            }
         }
         else
         {
            _loc7_ = true;
         }
         if(_loc6_ == this)
         {
            return false;
         }
         if(!(_loc7_ && _loc6_.isSelfSigned(param3)) && !_loc6_.isSigned(param1,param2,param3))
         {
            return false;
         }
         var _loc9_:RSAKey = _loc6_.getPublicKey();
         return verifyCertificate(_loc9_);
      }
      
      public function isSelfSigned(param1:Date) : Boolean
      {
         load();
         var _loc2_:RSAKey = getPublicKey();
         return verifyCertificate(_loc2_);
      }
      
      private function verifyCertificate(param1:RSAKey) : Boolean
      {
         var _loc3_:IHash = null;
         var _loc4_:String = null;
         var _loc2_:String = getAlgorithmIdentifier();
         switch(_loc2_)
         {
            case "1.2.840.113549.1.1.5":
               _loc3_ = new SHA1();
               _loc4_ = "1.3.14.3.2.26";
               break;
            case "1.2.840.113549.1.1.2":
               _loc3_ = new MD2();
               _loc4_ = "1.2.840.113549.2.2";
               break;
            case "1.2.840.113549.1.1.4":
               _loc3_ = new MD5();
               _loc4_ = "1.2.840.113549.2.5";
               break;
            default:
               return false;
         }
         var _loc5_:ByteArray = _obj2.toBeSigned_bin;
         var _loc7_:ByteArray = new ByteArray();
         param1.verify(_obj2.signature,_loc7_,_obj2.signature.length);
         _loc7_.position = 0;
         _loc5_ = _loc3_.hash(_loc5_);
         var _loc6_:Object = DER.parse(_loc7_,Type3.RSA_SIGNATURE);
         if(_loc6_.algorithm.algorithmId.toString() != _loc4_)
         {
            return false;
         }
         if(!ArrayUtil.equals(_loc6_.hash,_loc5_))
         {
            return false;
         }
         return true;
      }
      
      private function signCertificate(param1:RSAKey, param2:String) : ByteArray
      {
         var _loc3_:IHash = null;
         var _loc4_:String = null;
         switch(param2)
         {
            case "1.2.840.113549.1.1.5":
               _loc3_ = new SHA1();
               _loc4_ = "1.3.14.3.2.26";
               break;
            case "1.2.840.113549.1.1.2":
               _loc3_ = new MD2();
               _loc4_ = "1.2.840.113549.2.2";
               break;
            case "1.2.840.113549.1.1.4":
               _loc3_ = new MD5();
               _loc4_ = "1.2.840.113549.2.5";
               break;
            default:
               return null;
         }
         var _loc5_:ByteArray = _obj2.toBeSigned_bin;
         _loc5_ = _loc3_.hash(_loc5_);
         var _loc6_:Sequence = new Sequence();
         _loc6_[0] = new Sequence();
         _loc6_[0][0] = new ObjectIdentifier(0,0,_loc4_);
         _loc6_[0][1] = null;
         _loc6_[1] = new ByteString();
         _loc6_[1].writeBytes(_loc5_);
         _loc5_ = _loc6_.toDER();
         var _loc7_:ByteArray = new ByteArray();
         param1.sign(_loc5_,_loc7_,_loc5_.length);
         return _loc7_;
      }
      
      public function getPublicKey() : RSAKey
      {
         load();
         var _loc2_:ByteArray = _obj2.toBeSigned.subjectPublicKeyInfo.subjectPublicKey as ByteArray;
         _loc2_.position = 0;
         var _loc1_:Object = DER.parse(_loc2_,[{"name":"N"},{"name":"E"}]);
         return new RSAKey(_loc1_.N,_loc1_.E.valueOf());
      }
      
      public function getSubjectPrincipal() : String
      {
         load();
         return Base64.encodeByteArray(_obj2.toBeSigned.subject_bin);
      }
      
      public function getIssuerPrincipal() : String
      {
         load();
         return Base64.encodeByteArray(_obj2.toBeSigned.issuer_bin);
      }
      
      public function getAlgorithmIdentifier() : String
      {
         return _obj2.algorithm.algorithm.toString();
      }
      
      public function getNotBefore() : Date
      {
         return _obj2.toBeSigned.validity.notBefore.utcTime;
      }
      
      public function getNotAfter() : Date
      {
         return _obj2.toBeSigned.validity.notAfter.utcTime;
      }
      
      public function getCommonName() : String
      {
         var _loc6_:int = 0;
         var _loc3_:Object = null;
         var _loc1_:* = undefined;
         var _loc5_:* = undefined;
         var _loc4_:Array = _obj2.toBeSigned.subject.sequence;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc3_ = _loc4_[_loc6_][0];
            if(_loc3_.commonName)
            {
               _loc5_ = _loc3_.commonName.value;
               var _loc8_:int = 0;
               var _loc7_:* = _loc5_;
               for(var _loc2_:String in _loc7_)
               {
                  _loc1_ = _loc5_[_loc2_];
               }
               return _loc1_;
            }
            _loc6_++;
         }
         return "hi";
      }
   }
}

