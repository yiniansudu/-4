package com.game.engine.tile.utils
{
   import com.game.utils.VoBasic;
   
   public class Tile extends VoBasic
   {
      
      public var id:int;
      
      public var properties:Object;
      
      public function Tile()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXMLAttr(param1);
         id = int(param1.@id);
         properties = {};
         for each(var _loc2_:XML in param1.properties.property)
         {
            properties[String(_loc2_.@name)] = String(_loc2_.@value);
         }
      }
   }
}

