package com.game.engine.textures
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class TextureAtlas
   {
      
      private var _atlasXml:XML;
      
      private var mTextureRegions:Dictionary;
      
      private var mTextureFrames:Dictionary;
      
      private var mTextures:Dictionary;
      
      private var mAtlasTexture:BitmapData;
      
      private var mTexturePivots:Dictionary;
      
      private var _textures:Vector.<BitmapData>;
      
      private var _fill:Boolean;
      
      public function TextureAtlas(param1:BitmapData, param2:XML = null, param3:Boolean = false)
      {
         var _loc11_:String = null;
         var _loc18_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc16_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc4_:Rectangle = null;
         var _loc8_:Rectangle = null;
         super();
         _fill = param3;
         _atlasXml = param2;
         _textures = new Vector.<BitmapData>();
         mTextureFrames = new Dictionary();
         mTextureRegions = new Dictionary();
         mTextures = new Dictionary();
         mTexturePivots = new Dictionary();
         mAtlasTexture = param1;
         var _loc10_:Point = new Point();
         for each(var _loc17_:XML in param2.SubTexture)
         {
            _loc11_ = _loc17_.attribute("name");
            _loc18_ = parseFloat(_loc17_.attribute("x"));
            _loc15_ = parseFloat(_loc17_.attribute("y"));
            _loc7_ = parseFloat(_loc17_.attribute("width"));
            _loc9_ = parseFloat(_loc17_.attribute("height"));
            _loc13_ = parseFloat(_loc17_.attribute("frameX"));
            _loc14_ = parseFloat(_loc17_.attribute("frameY"));
            _loc12_ = parseFloat(_loc17_.attribute("frameWidth"));
            _loc16_ = parseFloat(_loc17_.attribute("frameHeight"));
            _loc5_ = parseFloat(_loc17_.attribute("pivotX"));
            _loc6_ = parseFloat(_loc17_.attribute("pivotY"));
            _loc4_ = new Rectangle(_loc18_,_loc15_,_loc7_,_loc9_);
            _loc8_ = _loc12_ > 0 && _loc16_ > 0 ? new Rectangle(_loc13_,_loc14_,_loc12_,_loc16_) : new Rectangle(0,0,_loc7_,_loc9_);
            addRegion(_loc11_,_loc4_,_loc8_);
            if(!isNaN(_loc5_))
            {
               _loc10_ = new Point(-_loc5_,-_loc6_);
            }
            mTexturePivots[_loc11_] = _loc10_;
         }
      }
      
      public function addRegion(param1:String, param2:Rectangle, param3:Rectangle = null) : void
      {
         mTextureRegions[param1] = param2;
         mTextureFrames[param1] = param3;
      }
      
      public function getTexture(param1:String) : Texture
      {
         var _loc3_:Texture = null;
         var _loc4_:Point = null;
         var _loc2_:Rectangle = mTextureRegions[param1];
         if(_loc2_ == null)
         {
            return null;
         }
         if(mTextures[param1])
         {
            return mTextures[param1];
         }
         for each(var _loc5_:Texture in mTextures)
         {
            if(_loc5_.region.equals(_loc2_))
            {
               _loc3_ = _loc5_;
               break;
            }
         }
         if(!_loc3_)
         {
            _loc3_ = fromTexture(mAtlasTexture,_loc2_,mTextureFrames[param1]);
            _loc3_.region = _loc2_;
            mTextures[param1] = _loc3_;
            _loc3_.frame = new Rectangle();
            _loc4_ = getPivot(param1);
            _loc3_.pivot = _loc4_;
         }
         return _loc3_;
      }
      
      private function getPivot(param1:String) : Point
      {
         for(var _loc2_:String in mTexturePivots)
         {
            if(_loc2_.indexOf(param1) == 0)
            {
               return mTexturePivots[_loc2_];
            }
         }
         return null;
      }
      
      private function fromTexture(param1:BitmapData, param2:Rectangle, param3:Rectangle) : Texture
      {
         var _loc5_:BitmapData = null;
         if(_fill)
         {
            _loc5_ = new BitmapData(param3.width,param3.height,true,0);
            _loc5_.copyPixels(param1,param2,new Point(-param3.x,-param3.y));
         }
         else
         {
            _loc5_ = new BitmapData(param2.width + -param3.x,param2.height + -param3.y,true,0);
            _loc5_.copyPixels(param1,param2,new Point(-param3.x,-param3.y));
         }
         return new Texture(_loc5_);
      }
      
      public function getTextures(param1:String) : Vector.<Texture>
      {
         var _loc3_:Vector.<String> = new Vector.<String>();
         var _loc2_:Vector.<Texture> = new Vector.<Texture>();
         getNames(param1,_loc3_);
         for each(var _loc4_:String in _loc3_)
         {
            _loc2_.push(getTexture(_loc4_));
         }
         if(_loc2_.length == 0)
         {
            return null;
         }
         return _loc2_;
      }
      
      public function getNames(param1:String = "", param2:Vector.<String> = null) : Vector.<String>
      {
         for(var _loc3_:String in mTextureRegions)
         {
            if(_loc3_.indexOf(param1) == 0)
            {
               param2.push(_loc3_);
            }
         }
         param2.sort(1);
         return param2;
      }
      
      public function dispose() : void
      {
         mAtlasTexture.dispose();
      }
   }
}

