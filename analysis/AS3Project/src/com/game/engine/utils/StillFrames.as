package com.game.engine.utils
{
   import com.adobe.crypto.MD5;
   import com.game.net.AssetItem;
   import flash.utils.ByteArray;
   import flash.utils.Endian;

   // 仅用于核对过的静态时间轴。1 表示该帧紧接前一个 ShowFrame，中间没有显示指令。
   public final class StillFrames
   {
      public static function forAsset(item:AssetItem) : Object
      {
         switch(item.url)
         {
            case "assets/man/3001/1.swf":
               return matches(item,99419,"01b6f46fa5bf47d1424b20054d561a8f") ? {
                  "idle":"01101101110110110111",
                  "walk":"0111011101110111",
                  "attack1":"0101011111101010101",
                  "attack2":"010111111010101011",
                  "hurtStand":"01111111111111111111",
                  "dead":"010111111111111111111111111"
               } : null;
            case "assets/man/3002/1.swf":
               return matches(item,111121,"358cd257a5783e15cbe455b872a0686a") ? {
                  "idle":"01101101110110110111",
                  "walk":"0110011101110111",
                  "attack1":"0101101010100101111111111",
                  "hurtStand":"011111111111111111",
                  "dead":"0101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101"
               } : null;
            case "assets/man/3004/1.swf":
               return matches(item,309559,"e5c45f9733195ebce972c62f91d686eb") ? {
                  "idle":"0111111111111111111",
                  "walk":"011011011011011",
                  "attack1":"010101110101111111111111111111111111111111111",
                  "dead":"011111111111111111111"
               } : null;
            case "assets/man/3006/1V1.swf":
               return matches(item,478901,"a6c190ea97242c9bfa481654ade0404e") ? {
                  "idle":"00000000100000000111",
                  "walk":"0010001000100111",
                  "hurtStand":"011111111111111111111",
                  "effect1":"0100001000001100100010000000010101101",
                  "effect2":"01000001111000001010101010101010101010101010100101111",
                  "effect3":"0100000111000000101010101010101010101010",
                  "dead":"0101111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
               } : null;
            case "assets/man/1001500/1.swf":
               return matches(item,3017829,"c1c6cfb1a337b600d469caeb8ed2c044") ? {
                  "idle":"011110111101111011110111101111",
                  "walk":"011110111101111011110111101111",
                  "attack1":"0101101111111111010101010101010101",
                  "effect1":"00110111111110100110110110110110110110110101111111111",
                  "effect2":"00110101010101011011011011011011011011011011",
                  "effect3":"0011010101000101010001000001010101111111111111111111010",
                  "dead":"011011011011010101010111111111111111111111111111111111111111",
                  "getup":"01010101011011011011011110111101111011110111101111"
               } : null;
            case "assets/man/3506/1V490.swf":
               return matches(item,858067,"6da901a7ef132eace2531ad3905dd506") ? {
                  "idle":"011101110111011011101110011101110111011011101110110111011101110111011",
                  "effect1":"01110111000000000000000000000000",
                  "effect2":"000000000000000000000000000000000000000000000000000000000000100111011101100100110101",
                  "effect21":"000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100111011101100100110101",
                  "effect22":"000000000000000000000000000000000000000000000000000000000000100111011101100100110101",
                  "dead":"000000000000000101110111011101"
               } : null;
         }
         return null;
      }

      // 仅作本地缓存键。保留文件头、所有指令和符号映射，只排除静态位图的像素负载。
      // 不修改加载器字节，不保存任何图片引用。陌生版本或不完整数据走原始绘制。
      private static function matches(item:AssetItem, length:uint, key:String) : Boolean
      {
         try
         {
            var source:ByteArray = item.loaderInfo.bytes;
            if(!source || source.length != length || source[0] != 70 || source[1] != 87 || source[2] != 83)
            {
               return false;
            }
            var data:ByteArray = new ByteArray();
            data.writeBytes(source);
            data.endian = Endian.LITTLE_ENDIAN;
            // 跳过 FWS 头、按位编码的 RECT、帧率和总帧数。
            data.position = 12 + Math.ceil((5 + 4 * (data[8] >> 3)) / 8);
            var kept:ByteArray = new ByteArray();
            var start:uint = 0;
            while(data.bytesAvailable >= 2)
            {
               var header:uint = data.readUnsignedShort();
               var tag:uint = header >> 6;
               var size:uint = header & 63;
               if(size == 63)
               {
                  size = data.readUnsignedInt();
               }
               if(size > data.bytesAvailable)
               {
                  return false;
               }
               if(tag == 0)
               {
                  kept.writeBytes(data,start);
                  return MD5.hashBinary(kept) == key;
               }
               // DefineBitsJPEG3 / DefineBitsLossless2 的标签头和角色 ID 仍参与匹配。
               if((tag == 35 || tag == 36) && size > 2)
               {
                  kept.writeBytes(data,start,data.position + 2 - start);
                  start = data.position + size;
               }
               data.position += size;
            }
         }
         catch(error:Error)
         {
            return false;
         }
         return false;
      }
   }
}
