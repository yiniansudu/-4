package com.hurlant.crypto.tls
{
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.crypto.hash.SHA1;
   import com.hurlant.util.Hex;
   import flash.utils.ByteArray;
   
   public class SSLSecurityParameters implements ISecurityParameters
   {
      
      public static const COMPRESSION_NULL:uint = 0;
      
      public static const PROTOCOL_VERSION:uint = 768;
      
      private var entity:uint;
      
      private var bulkCipher:uint;
      
      private var cipherType:uint;
      
      private var keySize:uint;
      
      private var keyMaterialLength:uint;
      
      private var keyBlock:ByteArray;
      
      private var IVSize:uint;
      
      private var MAC_length:uint;
      
      private var macAlgorithm:uint;
      
      private var hashSize:uint;
      
      private var compression:uint;
      
      private var masterSecret:ByteArray;
      
      private var clientRandom:ByteArray;
      
      private var serverRandom:ByteArray;
      
      private var pad_1:ByteArray;
      
      private var pad_2:ByteArray;
      
      private var ignoreCNMismatch:Boolean = true;
      
      private var trustAllCerts:Boolean = false;
      
      private var trustSelfSigned:Boolean = false;
      
      public var keyExchange:uint;
      
      public function SSLSecurityParameters(param1:uint, param2:ByteArray = null, param3:ByteArray = null)
      {
         super();
         this.entity = param1;
         reset();
      }
      
      public function get version() : uint
      {
         return 768;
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
         var _loc2_:int = 0;
         bulkCipher = CipherSuites.getBulkCipher(param1);
         cipherType = BulkCiphers.getType(bulkCipher);
         keySize = BulkCiphers.getExpandedKeyBytes(bulkCipher);
         keyMaterialLength = BulkCiphers.getKeyBytes(bulkCipher);
         IVSize = BulkCiphers.getIVSize(bulkCipher);
         keyExchange = CipherSuites.getKeyExchange(param1);
         macAlgorithm = CipherSuites.getMac(param1);
         hashSize = MACs.getHashSize(macAlgorithm);
         pad_1 = new ByteArray();
         pad_2 = new ByteArray();
         _loc2_ = 0;
         while(_loc2_ < 48)
         {
            pad_1.writeByte(54);
            pad_2.writeByte(92);
            _loc2_++;
         }
      }
      
      public function setCompression(param1:uint) : void
      {
         compression = param1;
      }
      
      public function setPreMasterSecret(param1:ByteArray) : void
      {
         var _loc10_:ByteArray = null;
         var _loc3_:ByteArray = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:ByteArray = new ByteArray();
         var _loc4_:ByteArray = new ByteArray();
         var _loc6_:SHA1 = new SHA1();
         var _loc5_:MD5 = new MD5();
         var _loc9_:ByteArray = new ByteArray();
         _loc9_.writeBytes(param1);
         _loc9_.writeBytes(clientRandom);
         _loc9_.writeBytes(serverRandom);
         masterSecret = new ByteArray();
         var _loc7_:uint = 65;
         _loc11_ = 0;
         while(_loc11_ < 3)
         {
            _loc2_.position = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc11_ + 1)
            {
               _loc2_.writeByte(_loc7_);
               _loc8_++;
            }
            _loc7_++;
            _loc2_.writeBytes(_loc9_);
            _loc10_ = _loc6_.hash(_loc2_);
            _loc4_.position = 0;
            _loc4_.writeBytes(param1);
            _loc4_.writeBytes(_loc10_);
            _loc3_ = _loc5_.hash(_loc4_);
            masterSecret.writeBytes(_loc3_);
            _loc11_++;
         }
         _loc9_.position = 0;
         _loc9_.writeBytes(masterSecret);
         _loc9_.writeBytes(serverRandom);
         _loc9_.writeBytes(clientRandom);
         keyBlock = new ByteArray();
         _loc2_ = new ByteArray();
         _loc4_ = new ByteArray();
         _loc7_ = 65;
         _loc11_ = 0;
         while(_loc11_ < 16)
         {
            _loc2_.position = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc11_ + 1)
            {
               _loc2_.writeByte(_loc7_);
               _loc8_++;
            }
            _loc7_++;
            _loc2_.writeBytes(_loc9_);
            _loc10_ = _loc6_.hash(_loc2_);
            _loc4_.position = 0;
            _loc4_.writeBytes(masterSecret);
            _loc4_.writeBytes(_loc10_,0);
            _loc3_ = _loc5_.hash(_loc4_);
            keyBlock.writeBytes(_loc3_);
            _loc11_++;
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
         var _loc9_:ByteArray = null;
         var _loc5_:ByteArray = null;
         var _loc8_:ByteArray = null;
         var _loc7_:SHA1 = new SHA1();
         var _loc6_:MD5 = new MD5();
         var _loc11_:ByteArray = new ByteArray();
         var _loc10_:ByteArray = new ByteArray();
         var _loc4_:ByteArray = new ByteArray();
         var _loc3_:ByteArray = new ByteArray();
         if(param1 == 1)
         {
            _loc3_.writeUnsignedInt(1129074260);
         }
         else
         {
            _loc3_.writeUnsignedInt(1397904978);
         }
         masterSecret.position = 0;
         _loc11_.writeBytes(param2);
         _loc11_.writeBytes(_loc3_);
         _loc11_.writeBytes(masterSecret);
         _loc11_.writeBytes(pad_1,0,40);
         _loc9_ = _loc7_.hash(_loc11_);
         _loc10_.writeBytes(masterSecret);
         _loc10_.writeBytes(pad_2,0,40);
         _loc10_.writeBytes(_loc9_);
         _loc5_ = _loc7_.hash(_loc10_);
         _loc11_ = new ByteArray();
         _loc11_.writeBytes(param2);
         _loc11_.writeBytes(_loc3_);
         _loc11_.writeBytes(masterSecret);
         _loc11_.writeBytes(pad_1);
         _loc9_ = _loc6_.hash(_loc11_);
         _loc10_ = new ByteArray();
         _loc10_.writeBytes(masterSecret);
         _loc10_.writeBytes(pad_2);
         _loc10_.writeBytes(_loc9_);
         _loc8_ = _loc6_.hash(_loc10_);
         _loc4_.writeBytes(_loc8_,0,_loc8_.length);
         _loc4_.writeBytes(_loc5_,0,_loc5_.length);
         var _loc12_:String = Hex.fromArray(_loc4_);
         _loc4_.position = 0;
         return _loc4_;
      }
      
      public function computeCertificateVerify(param1:uint, param2:ByteArray) : ByteArray
      {
         return null;
      }
      
      public function getConnectionStates() : Object
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:ByteArray = null;
         var _loc2_:ByteArray = null;
         var _loc11_:ByteArray = null;
         var _loc1_:ByteArray = null;
         var _loc9_:ByteArray = null;
         var _loc10_:ByteArray = null;
         var _loc8_:SSLConnectionState = null;
         var _loc4_:SSLConnectionState = null;
         if(masterSecret != null)
         {
            _loc7_ = hashSize as Number;
            _loc6_ = keySize as Number;
            _loc5_ = IVSize as Number;
            _loc3_ = new ByteArray();
            _loc2_ = new ByteArray();
            _loc11_ = new ByteArray();
            _loc1_ = new ByteArray();
            _loc9_ = new ByteArray();
            _loc10_ = new ByteArray();
            keyBlock.position = 0;
            keyBlock.readBytes(_loc3_,0,_loc7_);
            keyBlock.readBytes(_loc2_,0,_loc7_);
            keyBlock.readBytes(_loc11_,0,_loc6_);
            keyBlock.readBytes(_loc1_,0,_loc6_);
            keyBlock.readBytes(_loc9_,0,_loc5_);
            keyBlock.readBytes(_loc10_,0,_loc5_);
            keyBlock.position = 0;
            _loc8_ = new SSLConnectionState(bulkCipher,cipherType,macAlgorithm,_loc3_,_loc11_,_loc9_);
            _loc4_ = new SSLConnectionState(bulkCipher,cipherType,macAlgorithm,_loc2_,_loc1_,_loc10_);
            if(entity == 1)
            {
               return {
                  "read":_loc4_,
                  "write":_loc8_
               };
            }
            return {
               "read":_loc8_,
               "write":_loc4_
            };
         }
         return {
            "read":new SSLConnectionState(),
            "write":new SSLConnectionState()
         };
      }
   }
}

