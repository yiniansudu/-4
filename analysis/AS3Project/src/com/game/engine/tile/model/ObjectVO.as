package com.game.engine.tile.model
{
   import com.game.utils.Vector2D;
   import com.game.utils.VoBasic;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class ObjectVO extends VoBasic
   {
      
      public var name:String;
      
      public var type:String;
      
      public var x:Number;
      
      public var x1:int;
      
      public var y:int;
      
      public var width:int;
      
      public var height:int;
      
      public var gid:int;
      
      public var properties:Dictionary;
      
      public var polygon_points:Array;
      
      public var ellipse:Boolean;
      
      public function ObjectVO()
      {
         super();
      }
      
      override public function buildFormXMLAttr(param1:XML) : void
      {
         var _loc3_:String = null;
         var _loc7_:Array = null;
         var _loc8_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc11_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:Number = NaN;
         var _loc5_:Number = NaN;
         super.buildFormXMLAttr(param1);
         properties = new Dictionary();
         this.ellipse = false;
         for each(var _loc9_:XML in param1.properties.property)
         {
            properties[String(_loc9_.@name)] = String(_loc9_.@value);
            if(_loc9_.@type == "bool")
            {
               properties[String(_loc9_.@name)] = String(_loc9_.@value) == "true";
            }
         }
         if(param1.hasOwnProperty("polygon"))
         {
            _loc3_ = param1.polygon.@points;
            _loc7_ = _loc3_.split(" ");
            polygon_points = [];
            _loc8_ = 0;
            _loc10_ = 0;
            _loc6_ = 0;
            _loc12_ = 0;
            _loc11_ = 0;
            while(_loc11_ < _loc7_.length)
            {
               _loc4_ = _loc7_[_loc11_].split(",");
               polygon_points.push(new Point(_loc4_[0],_loc4_[1]));
               _loc8_ = Math.max(_loc4_[0],_loc8_);
               _loc10_ = Math.min(_loc4_[0],_loc10_);
               _loc6_ = Math.max(_loc4_[1],_loc6_);
               _loc12_ = Math.min(_loc4_[1],_loc12_);
               _loc11_++;
            }
            _loc2_ = Math.abs(_loc10_) + Math.abs(_loc8_);
            _loc5_ = Math.abs(_loc12_) + Math.abs(_loc6_);
            this.width = _loc2_;
            this.height = _loc5_;
            trace(_loc3_);
         }
         else if(param1.hasOwnProperty("ellipse"))
         {
            ellipse = true;
         }
      }
      
      public function clone() : ObjectVO
      {
         var _loc1_:ObjectVO = new ObjectVO();
         _loc1_.gid = this.gid;
         _loc1_.name = this.name;
         _loc1_.type = this.type;
         _loc1_.x = this.x;
         _loc1_.y = this.y;
         _loc1_.width = this.width;
         _loc1_.height = this.height;
         _loc1_.properties = new Dictionary();
         for(var _loc2_:String in this.properties)
         {
            _loc1_.properties[_loc2_] = this.properties[_loc2_];
         }
         return _loc1_;
      }
      
      public function getCenter() : Vector2D
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!this.polygon_points)
         {
            if(this.ellipse)
            {
               _loc2_ = this.width / 2;
               _loc1_ = this.width / 2;
            }
            else
            {
               _loc2_ = this.width / 2;
               _loc1_ = this.height / 2;
            }
         }
         return new Vector2D(this.x + _loc2_,this.y + _loc1_);
      }
   }
}

