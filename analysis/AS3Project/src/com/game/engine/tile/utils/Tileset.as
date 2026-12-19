package com.game.engine.tile.utils
{
   import com.game.utils.VoBasic;
   
   public class Tileset extends VoBasic
   {
      
      public var firstgid:String;
      
      public var name:String;
      
      public var tilewidth:Number;
      
      public var tileheight:Number;
      
      public var image:String;
      
      public var imageWidth:Number;
      
      public var imageHeight:Number;
      
      public var spacing:int;
      
      public var margin:int;
      
      public var tileoffsetX:int;
      
      public var tileoffsetY:int;
      
      public var path:String;
      
      public var tiles:Vector.<Tile>;
      
      public function Tileset()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc2_:Tile = null;
         super.buildFormXMLAttr(param1);
         image = param1.image.@source;
         imageWidth = Number(param1.image.@width);
         imageHeight = Number(param1.image.@height);
         tileoffsetX = param1.tileoffset.@x;
         tileoffsetY = param1.tileoffset.@y;
         tiles = new Vector.<Tile>();
         for each(var _loc3_:XML in param1.tile)
         {
            _loc2_ = new Tile();
            _loc2_.buildFormXML(_loc3_);
            tiles.push(_loc2_);
         }
      }
   }
}

