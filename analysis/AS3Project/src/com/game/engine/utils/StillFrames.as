package com.game.engine.utils
{
   import com.game.net.AssetItem;
   import flash.utils.ByteArray;

   // 仅用于核对过的静态时间轴。1 表示该帧紧接前一个 ShowFrame，中间没有显示指令。
   public final class StillFrames
   {
      public static function forAsset(item:AssetItem) : Object
      {
         switch(item.url)
         {
            case "assets/man/3001/1.swf":
               return matches(item,99419,"78aa561f1c2c962741c5a11fd248363dfebc8b7d942ca2fa5200eab16501ff62") ? {
                  "idle":"01101101110110110111",
                  "walk":"0111011101110111",
                  "attack1":"0101011111101010101",
                  "attack2":"010111111010101011",
                  "hurtStand":"01111111111111111111",
                  "dead":"010111111111111111111111111"
               } : null;
            case "assets/man/3002/1.swf":
               return matches(item,111121,"c3937e8ec837cdc38a0ce7de183fdd1cfc1407d8b3fca806fd0b43114167fa12") ? {
                  "idle":"01101101110110110111",
                  "walk":"0110011101110111",
                  "attack1":"0101101010100101111111111",
                  "hurtStand":"011111111111111111",
                  "dead":"0101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101101"
               } : null;
            case "assets/man/3004/1.swf":
               return matches(item,309559,"3adeb928c6aa5fdda6f5634bf92eb9c56568c57a6697f5f08c41f88ea69cdc2b") ? {
                  "idle":"0111111111111111111",
                  "walk":"011011011011011",
                  "attack1":"010101110101111111111111111111111111111111111",
                  "dead":"011111111111111111111"
               } : null;
            case "assets/man/3006/1V1.swf":
               return matches(item,478901,"b552234e3d609723d09449fa833eef4afcf0fc96d84e9a7c8bef38fbd6698581") ? {
                  "idle":"00000000100000000111",
                  "walk":"0010001000100111",
                  "hurtStand":"011111111111111111111",
                  "effect1":"0100001000001100100010000000010101101",
                  "effect2":"01000001111000001010101010101010101010101010100101111",
                  "effect3":"0100000111000000101010101010101010101010",
                  "dead":"0101111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111"
               } : null;
            case "assets/man/1001500/1.swf":
               return matches(item,3017829,"605d3c6461e3d23a48cbcedc52ec7264e5751848cfb469352bb2d6708b6f2be0") ? {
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
               return matches(item,858067,"1ac8b5115da744e81be452096ab2e1991c35e67ec45073963957e6ccfbb8fe1b") ? {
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

      // AIR 提供解压后的 FWS。头、标签、形状和全部像素都参与校验。
      // 只在解析本次资源时计算一次，不跨 Loader 保存引用或命中结果。
      private static function matches(item:AssetItem, length:uint, key:String) : Boolean
      {
         try
         {
            if(item.isRemove || !item.loaderInfo)
            {
               return false;
            }
            var source:ByteArray = item.loaderInfo.bytes;
            return source && source.length == length && source[0] == 70 &&
               source[1] == 87 && source[2] == 83 && AssetDigest.sha256(source) == key;
         }
         catch(error:Error)
         {
            return false;
         }
         return false;
      }
   }
}
