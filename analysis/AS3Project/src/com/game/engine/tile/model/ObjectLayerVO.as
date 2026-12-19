package com.game.engine.tile.model
{
   import flash.utils.Dictionary;
   
   public class ObjectLayerVO extends LayerVO
   {
      
      public var objects:Vector.<ObjectVO>;
      
      public var properties:Dictionary;
      
      public function ObjectLayerVO()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc3_:ObjectVO = null;
         super.buildFormXMLAttr(param1);
         properties = new Dictionary();
         for each(var _loc4_:XML in param1.properties.property)
         {
            properties[String(_loc4_.@name)] = String(_loc4_.@value);
         }
         objects = new Vector.<ObjectVO>();
         for each(var _loc2_:XML in param1.object)
         {
            _loc3_ = new ObjectVO();
            _loc3_.buildFormXMLAttr(_loc2_);
            objects.push(_loc3_);
         }
      }
   }
}

