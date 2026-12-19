package com.hurlant.crypto.tls
{
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.crypto.hash.SHA1;
   import com.hurlant.crypto.prng.TLSPRF;
   import com.hurlant.crypto.rsa.RSAKey;
   import com.hurlant.util.Hex;
   import flash.utils.ByteArray;
   
   public class TLSSecurityParameters implements ISecurityParameters
   {
      
      public static const COMPRESSION_NULL:uint = 0;
      
      public static var IGNORE_CN_MISMATCH:Boolean = true;
      
      public static var ENABLE_USER_CLIENT_CERTIFICATE:Boolean = false;
      
      public static var USER_CERTIFICATE:String;
      
      public static const PROTOCOL_VERSION:uint = 769;
      
      private var cert:ByteArray;
      
      private var key:RSAKey;
      
      private var entity:uint;
      
      private var bulkCipher:uint;
      
      private var cipherType:uint;
      
      private var keySize:uint;
      
      private var keyMaterialLength:uint;
      
      private var IVSize:uint;
      
      private var macAlgorithm:uint;
      
      private var hashSize:uint;
      
      private var compression:uint;
      
      private var masterSecret:ByteArray;
      
      private var clientRandom:ByteArray;
      
      private var serverRandom:ByteArray;
      
      private var ignoreCNMismatch:Boolean = true;
      
      private var trustAllCerts:Boolean = false;
      
      private var trustSelfSigned:Boolean = false;
      
      private var tlsDebug:Boolean = false;
      
      public var keyExchange:uint;
      
      public function TLSSecurityParameters(param1:uint, param2:ByteArray = null, param3:RSAKey = null)
      {
         super();
         this.entity = param1;
         reset();
         key = param3;
         cert = param2;
      }
      
      public function get version() : uint
      {
         return 769;
      }
      
      public function reset() : void
      {
         bulkCipher = 0;
         cipherType = 1;
         macAlgorithm = 0;
         compression = 0;
         masterSecret = null;
      }
      
      public function getBulkCipher() : uint
      {
         return bulkCipher;
      }
      
      public function getCipherType() : uint
      {
         return cipherType;
      }
      
      public function getMacAlgorithm() : uint
      {
         return macAlgorithm;
      }
      
      public function setCipher(param1:uint) : void
      {
         bulkCipher = CipherSuites.getBulkCipher(param1);
         cipherType = BulkCiphers.getType(bulkCipher);
         keySize = BulkCiphers.getExpandedKeyBytes(bulkCipher);
         keyMaterialLength = BulkCiphers.getKeyBytes(bulkCipher);
         IVSize = BulkCiphers.getIVSize(bulkCipher);
         keyExchange = CipherSuites.getKeyExchange(param1);
         macAlgorithm = CipherSuites.getMac(param1);
         hashSize = MACs.getHashSize(macAlgorithm);
      }
      
      public function setCompression(param1:uint) : void
      {
         compression = param1;
      }
      
      public function setPreMasterSecret(param1:ByteArray) : void
      {
         var _loc3_:ByteArray = new ByteArray();
         _loc3_.writeBytes(clientRandom,0,clientRandom.length);
         _loc3_.writeBytes(serverRandom,0,serverRandom.length);
         var _loc2_:TLSPRF = new TLSPRF(param1,"master secret",_loc3_);
         masterSecret = new ByteArray();
         _loc2_.nextBytes(masterSecret,48);
         if(tlsDebug)
         {
            trace("Master Secret: " + Hex.fromArray(masterSecret,true));
         }
      }
      
      public function setClientRandom(param1:ByteArray) : void
      {
         clientRandom = param1;
      }
      
      public function setServerRandom(param1:ByteArray) : void
      {
         serverRandom = param1;
      }
      
      public function get useRSA() : Boolean
      {
         return KeyExchanges.useRSA(keyExchange);
      }
      
      public function computeVerifyData(param1:uint, param2:ByteArray) : ByteArray
      {
         var _loc5_:ByteArray = new ByteArray();
         var _loc6_:MD5 = new MD5();
         if(tlsDebug)
         {
            trace("Handshake value: " + Hex.fromArray(param2,true));
         }
         _loc5_.writeBytes(_loc6_.hash(param2),0,_loc6_.getHashSize());
         var _loc4_:SHA1 = new SHA1();
         _loc5_.writeBytes(_loc4_.hash(param2),0,_loc4_.getHashSize());
         if(tlsDebug)
         {
            trace("Seed in: " + Hex.fromArray(_loc5_,true));
         }
         var _loc3_:TLSPRF = new TLSPRF(masterSecret,param1 == 1 ? "client finished" : "server finished",_loc5_);
         var _loc7_:ByteArray = new ByteArray();
         _loc3_.nextBytes(_loc7_,12);
         if(tlsDebug)
         {
            trace("Finished out: " + Hex.fromArray(_loc7_,true));
         }
         _loc7_.position = 0;
         return _loc7_;
      }
      
      public function computeCertificateVerify(param1:uint, param2:ByteArray) : ByteArray
      {
         var _loc4_:ByteArray = new ByteArray();
         var _loc5_:MD5 = new MD5();
         _loc4_.writeBytes(_loc5_.hash(param2),0,_loc5_.getHashSize());
         var _loc3_:SHA1 = new SHA1();
         _loc4_.writeBytes(_loc3_.hash(param2),0,_loc3_.getHashSize());
         _loc4_.position = 0;
         var _loc6_:ByteArray = new ByteArray();
         key.sign(_loc4_,_loc6_,_loc4_.bytesAvailable);
         _loc6_.position = 0;
         return _loc6_;
      }
      
      public function getConnectionStates() : Object
      {
         var _loc6_:ByteArray = null;
         var _loc3_:TLSPRF = null;
         var _loc4_:ByteArray = null;
         var _loc2_:ByteArray = null;
         var _loc10_:ByteArray = null;
         var _loc1_:ByteArray = null;
         var _loc8_:ByteArray = null;
         var _loc9_:ByteArray = null;
         var _loc7_:TLSConnectionState = null;
         var _loc5_:TLSConnectionState = null;
         if(masterSecret != null)
         {
            _loc6_ = new ByteArray();
            _loc6_.writeBytes(serverRandom,0,serverRandom.length);
            _loc6_.writeBytes(clientRandom,0,clientRandom.length);
            _loc3_ = new TLSPRF(masterSecret,"key expansion",_loc6_);
            _loc4_ = new ByteArray();
            _loc3_.nextBytes(_loc4_,hashSize);
            _loc2_ = new ByteArray();
            _loc3_.nextBytes(_loc2_,hashSize);
            _loc10_ = new ByteArray();
            _loc3_.nextBytes(_loc10_,keyMaterialLength);
            _loc1_ = new ByteArray();
            _loc3_.nextBytes(_loc1_,keyMaterialLength);
            _loc8_ = new ByteArray();
            _loc3_.nextBytes(_loc8_,IVSize);
            _loc9_ = new ByteArray();
            _loc3_.nextBytes(_loc9_,IVSize);
            _loc7_ = new TLSConnectionState(bulkCipher,cipherType,macAlgorithm,_loc4_,_loc10_,_loc8_);
            _loc5_ = new TLSConnectionState(bulkCipher,cipherType,macAlgorithm,_loc2_,_loc1_,_loc9_);
            if(entity == 1)
            {
               return {
                  "read":_loc5_,
                  "write":_loc7_
               };
            }
            return {
               "read":_loc7_,
               "write":_loc5_
            };
         }
         return {
            "read":new TLSConnectionState(),
            "write":new TLSConnectionState()
         };
      }
   }
}

