package com.game.engine.utils
{
   import flash.utils.ByteArray;

   // FIPS 180-4 SHA-256，只用于白名单内的完整素材，不改变加载器游标和字节序。
   internal final class AssetDigest
   {
      private static const K:Vector.<uint> = new <uint>[
         0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,
         0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,
         0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,
         0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,
         0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,
         0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,
         0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,
         0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2
      ];

      internal static function sha256(source:ByteArray) : String
      {
         var data:ByteArray = new ByteArray();
         data.writeBytes(source);
         data.writeByte(0x80);
         while((data.length & 63) != 56)
         {
            data.writeByte(0);
         }
         data.writeUnsignedInt(source.length >>> 29);
         data.writeUnsignedInt(source.length << 3);
         data.position = 0;

         var state:Vector.<uint> = new <uint>[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,
                                             0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19];
         var w:Vector.<uint> = new Vector.<uint>(64,true);
         var i:int;
         while(data.bytesAvailable)
         {
            for(i = 0; i < 16; i++)
            {
               w[i] = data.readUnsignedInt();
            }
            for(; i < 64; i++)
            {
               var x:uint = w[i-15];
               var y:uint = w[i-2];
               var s0:uint = ((x >>> 7) | (x << 25)) ^ ((x >>> 18) | (x << 14)) ^ (x >>> 3);
               var s1:uint = ((y >>> 17) | (y << 15)) ^ ((y >>> 19) | (y << 13)) ^ (y >>> 10);
               w[i] = w[i-16] + s0 + w[i-7] + s1;
            }
            var a:uint = state[0], b:uint = state[1], c:uint = state[2], d:uint = state[3];
            var e:uint = state[4], f:uint = state[5], g:uint = state[6], h:uint = state[7];
            for(i = 0; i < 64; i++)
            {
               var upper1:uint = ((e >>> 6) | (e << 26)) ^ ((e >>> 11) | (e << 21)) ^ ((e >>> 25) | (e << 7));
               var upper0:uint = ((a >>> 2) | (a << 30)) ^ ((a >>> 13) | (a << 19)) ^ ((a >>> 22) | (a << 10));
               var t1:uint = h + upper1 + ((e & f) ^ (~e & g)) + K[i] + w[i];
               var t2:uint = upper0 + ((a & b) ^ (a & c) ^ (b & c));
               h = g;
               g = f;
               f = e;
               e = d + t1;
               d = c;
               c = b;
               b = a;
               a = t1 + t2;
            }
            state[0] += a;
            state[1] += b;
            state[2] += c;
            state[3] += d;
            state[4] += e;
            state[5] += f;
            state[6] += g;
            state[7] += h;
         }
         data.clear();
         var digest:String = "";
         for each(var word:uint in state)
         {
            digest += ("00000000" + word.toString(16)).substr(-8);
         }
         return digest;
      }
   }
}
