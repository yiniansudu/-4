package com.game.engine.textures
{
   import com.game.engine.utils.BitmapUtils;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class Texture
   {
      
      public var frame:Rectangle;
      
      public var region:Rectangle;
      
      public var pivot:Point;
      
      private var _bd:BitmapData;
      
      public function Texture(param1:BitmapData)
      {
         super();
         _bd = param1;
      }
      
      public static function drawMcToTextures(param1:MovieClip, param2:Boolean = true, param3:Number = 1, param4:Number = 1, param5:Boolean = false, param6:Array = null, param7:Boolean = false, repeats:String = null) : Vector.<Texture>
      {
         var _loc10_:Texture = null;
         var _loc13_:BitmapData = null;
         var _loc12_:Rectangle = null;
         var _loc11_:int = 0;
         var _loc8_:Vector.<Texture> = new Vector.<Texture>();
         var _loc9_:Array = BitmapUtils.drawMcToBitmapdatas(param1,param2,true,param3,param4,param5,param6,param7,repeats);
         _loc11_ = 0;
         while(_loc11_ < _loc9_[0].length)
         {
            _loc13_ = _loc9_[0][_loc11_];
            if(!_loc13_)
            {
               _loc8_.push(null);
            }
            else
            {
               _loc12_ = _loc9_[1][_loc11_];
               _loc10_ = new Texture(_loc13_);
               _loc10_.frame = _loc12_;
               _loc10_.pivot = new Point(_loc12_.x,_loc12_.y);
               _loc8_.push(_loc10_);
            }
            _loc11_++;
         }
         return _loc8_;
      }
      
      public static function drawMcToTexturesSync(param1:Array) : Vector.<Texture>
      {
         var _loc4_:Texture = null;
         var _loc5_:BitmapData = null;
         var _loc2_:Rectangle = null;
         var _loc6_:int = 0;
         var _loc3_:Vector.<Texture> = new Vector.<Texture>();
         _loc6_ = 0;
         while(_loc6_ < param1[0].length)
         {
            _loc5_ = param1[0][_loc6_];
            _loc2_ = param1[1][_loc6_];
            _loc4_ = new Texture(_loc5_);
            _loc4_.frame = _loc2_;
            _loc4_.pivot = new Point(_loc2_.x,_loc2_.y);
            _loc3_.push(_loc4_);
            _loc6_++;
         }
         return _loc3_;
      }
      
      public static function empty(param1:int, param2:int) : Texture
      {
         var _loc4_:BitmapData = new BitmapData(param1,param2,true,0);
         var _loc3_:Texture = new Texture(_loc4_);
         _loc3_.frame = new Rectangle(0,0,param1,param2);
         _loc3_.pivot = new Point(_loc3_.frame.x,_loc3_.frame.y);
         return _loc3_;
      }
      
      public function set bd(param1:BitmapData) : void
      {
         _bd = param1;
      }
      
      public function get bd() : BitmapData
      {
         return _bd;
      }
   }
}

