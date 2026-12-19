package com.game.net.vo
{
   public class AssetVO
   {
      
      public var id:int;
      
      public var url:String;
      
      public var type:String;
      
      public var data:Object;
      
      public function AssetVO(param1:String, param2:String, param3:Object = null)
      {
         super();
         this.url = param1;
         this.type = param2;
         this.data = param3;
      }
   }
}

