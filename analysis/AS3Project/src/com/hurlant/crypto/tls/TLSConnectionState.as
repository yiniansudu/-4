package com.hurlant.crypto.tls
{
   import com.hurlant.crypto.hash.HMAC;
   import com.hurlant.crypto.symmetric.ICipher;
   import com.hurlant.crypto.symmetric.IVMode;
   import com.hurlant.util.ArrayUtil;
   import flash.utils.ByteArray;
   
   public class TLSConnectionState implements IConnectionState
   {
      
      private var bulkCipher:uint;
      
      private var cipherType:uint;
      
      private var CIPHER_key:ByteArray;
      
      private var CIPHER_IV:ByteArray;
      
      private var cipher:ICipher;
      
      private var ivmode:IVMode;
      
      private var macAlgorithm:uint;
      
      private var MAC_write_secret:ByteArray;
      
      private var hmac:HMAC;
      
      private var seq_lo:uint;
      
      private var seq_hi:uint;
      
      public function TLSConnectionState(param1:uint = 0, param2:uint = 0, param3:uint = 0, param4:ByteArray = null, param5:ByteArray = null, param6:ByteArray = null)
      {
         super();
         this.bulkCipher = param1;
         this.cipherType = param2;
         this.macAlgorithm = param3;
         MAC_write_secret = param4;
         hmac = MACs.getHMAC(param3);
         CIPHER_key = param5;
         CIPHER_IV = param6;
         cipher = BulkCiphers.getCipher(param1,param5,769);
         if(cipher is IVMode)
         {
            ivmode = cipher as IVMode;
            ivmode.IV = param6;
         }
      }
      
      public function decrypt(param1:uint, param2:uint, param3:ByteArray) : ByteArray
      {
         var _loc4_:ByteArray = null;
         var _loc5_:ByteArray = null;
         var _loc7_:uint = 0;
         var _loc6_:ByteArray = null;
         var _loc8_:ByteArray = null;
         if(cipherType == 0)
         {
            if(bulkCipher != 0)
            {
               cipher.decrypt(param3);
            }
         }
         else
         {
            _loc4_ = new ByteArray();
            _loc4_.writeBytes(param3,param3.length - CIPHER_IV.length,CIPHER_IV.length);
            cipher.decrypt(param3);
            CIPHER_IV = _loc4_;
            ivmode.IV = _loc4_;
         }
         if(macAlgorithm != 0)
         {
            _loc5_ = new ByteArray();
            _loc7_ = param3.length - hmac.getHashSize();
            _loc5_.writeUnsignedInt(seq_hi);
            _loc5_.writeUnsignedInt(seq_lo);
            _loc5_.writeByte(param1);
            _loc5_.writeShort(769);
            _loc5_.writeShort(_loc7_);
            if(_loc7_ != 0)
            {
               _loc5_.writeBytes(param3,0,_loc7_);
            }
            _loc6_ = hmac.compute(MAC_write_secret,_loc5_);
            _loc8_ = new ByteArray();
            _loc8_.writeBytes(param3,_loc7_,hmac.getHashSize());
            if(!ArrayUtil.equals(_loc6_,_loc8_))
            {
               throw new TLSError("Bad Mac Data",20);
            }
            param3.length = _loc7_;
            param3.position = 0;
         }
         seq_lo = seq_lo + 1;
         if(seq_lo == 0)
         {
            seq_hi = seq_hi + 1;
         }
         return param3;
      }
      
      public function encrypt(param1:uint, param2:ByteArray) : ByteArray
      {
         var _loc4_:ByteArray = null;
         var _loc3_:ByteArray = null;
         var _loc5_:ByteArray = null;
         if(macAlgorithm != 0)
         {
            _loc4_ = new ByteArray();
            _loc4_.writeUnsignedInt(seq_hi);
            _loc4_.writeUnsignedInt(seq_lo);
            _loc4_.writeByte(param1);
            _loc4_.writeShort(769);
            _loc4_.writeShort(param2.length);
            if(param2.length != 0)
            {
               _loc4_.writeBytes(param2,0,param2.length);
            }
            _loc5_ = hmac.compute(MAC_write_secret,_loc4_);
            param2.position = param2.length;
            param2.writeBytes(_loc5_);
         }
         param2.position = 0;
         if(cipherType == 0)
         {
            if(bulkCipher != 0)
            {
               cipher.encrypt(param2);
            }
         }
         else
         {
            cipher.encrypt(param2);
            _loc3_ = new ByteArray();
            _loc3_.writeBytes(param2,param2.length - CIPHER_IV.length,CIPHER_IV.length);
            CIPHER_IV = _loc3_;
            ivmode.IV = _loc3_;
         }
         seq_lo = seq_lo + 1;
         if(seq_lo == 0)
         {
            seq_hi = seq_hi + 1;
         }
         return param2;
      }
   }
}

