package com.game.engine.utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.System;
   import flash.utils.getQualifiedClassName;
   import utils.Debug;
   
   public class BitmapUtils
   {
      
      private static const HELD_FRAME:Object = {};

      public static const EMPTY:BitmapData = new BitmapData(1,1,true,0);
      
      public function BitmapUtils()
      {
         super();
      }
      
      public static function buildRows(param1:BitmapData, param2:Rectangle) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc3_:Array = new Array(Math.ceil(param1.width / param2.width));
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            param2.x = _loc5_ * param2.width;
            _loc4_ = new BitmapData(param2.width,param2.height,true,0);
            _loc4_.copyPixels(param1,param2,new Point());
            _loc3_[_loc5_] = new Bitmap(_loc4_,"auto",true);
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function buildCols(param1:BitmapData, param2:Rectangle) : Array
      {
         var _loc5_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc3_:Array = new Array(Math.ceil(param1.height / param2.height));
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            param2.y = _loc5_ * param2.height;
            _loc4_ = new BitmapData(param2.width,param2.height,true,0);
            _loc4_.copyPixels(param1,param2,new Point());
            _loc3_[_loc5_] = _loc4_;
            _loc5_++;
         }
         return _loc3_;
      }
      
      public static function buildRowCol(param1:BitmapData, param2:int, param3:int, param4:Rectangle = null) : Array
      {
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:BitmapData = null;
         var _loc6_:Array = [];
         var _loc5_:Rectangle = new Rectangle();
         _loc5_.width = param1.width / param2;
         _loc5_.height = param1.height / param3;
         if(param4)
         {
            _loc5_ = param4;
         }
         _loc9_ = 0;
         while(_loc9_ < param3)
         {
            _loc5_.y = _loc9_ * _loc5_.height;
            _loc8_ = 0;
            while(_loc8_ < param2)
            {
               _loc5_.x = _loc8_ * _loc5_.width;
               _loc7_ = new BitmapData(_loc5_.width,_loc5_.height,true,0);
               _loc7_.copyPixels(param1,_loc5_,new Point());
               _loc6_.push(_loc7_);
               _loc8_++;
            }
            _loc9_++;
         }
         return _loc6_;
      }
      
      public static function drawMcToBitmapdatas(param1:MovieClip, param2:Boolean, param3:Boolean, param4:Number, param5:Number, param6:Boolean = false, param7:Array = null, param8:Boolean = false, repeats:String = null) : Array
      {
         var _loc15_:Array = null;
         var _loc14_:BitmapData = null;
         var _loc20_:Rectangle = null;
         var _loc10_:Matrix = null;
         var _loc26_:int = 0;
         var _loc9_:* = null;
         var _loc19_:int = 0;
         var _loc17_:* = 0;
         var _loc18_:int = 0;
         var _loc21_:String = null;
         param1.gotoAndStop(1);
         var _loc23_:Array = [];
         var _loc12_:int = param1.totalFrames;
         Debug.log("drawMcToBitmapdatas==tol: " + _loc12_);
         Debug.log("==============================mc.name: " + param1.name,"fill=" + param2,"useKeyFrame=" + param3,"scaleX=" + param4,"useSameRec=" + param6);
         Debug.log("==============================mc.keys: " + param1.keys);
         if(param1.keys)
         {
            param3 = false;
            param1.keys = param1.keys.sort(16);
         }
         if(param1.keyFrames)
         {
            _loc15_ = param1.keyFrames;
         }
         if(repeats && (repeats.length != _loc12_ || param2 || !param3 || param6 || param7 || _loc15_ || param8))
         {
            repeats = null;
         }
         var guardParts:Boolean = repeats == StillFrames.FRESH_EFFECT || repeats == StillFrames.DEFAULT_EFFECT;
         var parts:Vector.<DisplayObject> = guardParts ? new Vector.<DisplayObject>() : null;
         var _loc22_:Rectangle = new Rectangle();
         var _loc24_:Sprite = new Sprite();
         _loc24_.addChild(param1);
         param1.scaleX = param4;
         param1.scaleY = param5;
         var _loc16_:Vector.<Rectangle> = new Vector.<Rectangle>();
         var _loc13_:int = 0;
         _loc26_ = 0;
         while(_loc26_ < _loc12_)
         {
            _loc13_ = _loc26_ + 1;
            param1.gotoAndStop(_loc13_);
            _loc20_ = _loc24_.getBounds(_loc24_);
            _loc20_.x = int(_loc20_.x);
            _loc20_.y = int(_loc20_.y);
            _loc20_.left = int(_loc20_.left);
            _loc20_.right = int(_loc20_.right);
            if(_loc26_ == 0)
            {
               _loc22_ = _loc20_.clone();
            }
            else
            {
               if(_loc20_.left < _loc22_.left)
               {
                  _loc22_.left = _loc20_.left;
               }
               if(_loc20_.right > _loc22_.right)
               {
                  _loc22_.right = _loc20_.right;
               }
               if(_loc20_.top < _loc22_.top)
               {
                  _loc22_.top = _loc20_.top;
               }
               if(_loc20_.bottom > _loc22_.bottom)
               {
                  _loc22_.bottom = _loc20_.bottom;
               }
            }
            _loc16_.push(_loc20_);
            _loc26_++;
         }
         var _loc11_:Object = {};
         var _loc25_:Array = [];
         _loc19_ = 0;
         for(; _loc19_ < _loc12_; _loc19_++)
         {
            _loc13_ = _loc19_ + 1;
            if(param1.keys)
            {
               _loc13_ = int(param1.keys[_loc26_]);
            }
            if(param7)
            {
               _loc17_ = -1;
               _loc18_ = 0;
               while(_loc18_ < param7.length)
               {
                  if(typeof param7[_loc18_] == "object")
                  {
                     if(param7[_loc18_][0] == _loc13_)
                     {
                        _loc17_ = _loc18_;
                        break;
                     }
                  }
                  else if(typeof param7[_loc18_] == "number")
                  {
                     if(param7[_loc18_] == _loc13_)
                     {
                        _loc17_ = _loc18_;
                        break;
                     }
                  }
                  _loc18_++;
               }
               if(_loc17_ == -1)
               {
                  _loc23_.push(null);
                  _loc25_.push(null);
                  continue;
               }
            }
            if(_loc15_)
            {
               if(_loc13_ < _loc15_[0] || _loc15_.length == 0)
               {
                  _loc23_.push(_loc14_);
                  _loc25_.push(_loc22_);
                  continue;
               }
               if(_loc13_ == _loc15_[0])
               {
                  _loc15_.shift();
               }
            }
            param1.gotoAndStop(_loc13_);
            if(param8)
            {
               changeFashion(param1,_loc13_);
            }
            _loc20_ = _loc16_[_loc19_];
            if(param2 == false)
            {
               _loc22_ = _loc20_;
            }
            _loc25_.push(_loc22_);
            _loc21_ = int(_loc20_.x) + "-" + int(_loc20_.y) + "-" + int(_loc20_.width) + "-" + int(_loc20_.height);
            if(param6 && _loc11_[_loc21_])
            {
               _loc14_ = _loc11_[_loc21_];
            }
            else
            {
               _loc10_ = new Matrix();
               _loc10_.tx = -_loc22_.left;
               _loc10_.ty = -_loc22_.top;
               _loc22_.width = int(_loc22_.width);
               _loc22_.height = int(_loc22_.height);
               if(isNaN(_loc22_.width))
               {
                  _loc22_.width = 1;
               }
               if(isNaN(_loc22_.height))
               {
                  _loc22_.height = 1;
               }
               if(_loc22_.width <= 0)
               {
                  _loc22_.width = 1;
               }
               if(_loc22_.height <= 0)
               {
                  _loc22_.height = 1;
               }
               if(repeats && parts && !StillFrames.unchangedParts(param1,_loc13_,parts))
               {
                  repeats = null;
               }
               // 时间轴和矩形照常推进，仅在必经去重的路径上标记静帧。
               if(repeats && _loc19_ > 0 && repeats.charAt(_loc19_) == "1" && _loc22_.equals(_loc25_[_loc19_ - 1]))
               {
                  _loc23_.push(HELD_FRAME);
                  continue;
               }
               try
               {
                  _loc14_ = new BitmapData(_loc22_.width,_loc22_.height,true,0);
               }
               catch(error:Error)
               {
                  trace("flash.system.System.freeMemory=",System.freeMemory / 1024 / 1024);
                  trace("flash.system.System.totalMemoryNumber=",System.totalMemoryNumber / 1024 / 1024);
                  trace(error);
                  throw new Error(_loc22_ + "_w=" + _loc22_.width + "_h=" + _loc22_.height + "__" + _loc12_ + "__i=" + _loc19_);
               }
               _loc14_.draw(_loc24_,_loc10_);
               if(param6)
               {
                  _loc11_[_loc21_] = _loc14_;
               }
            }
            _loc23_.push(_loc14_);
         }
         if(param3 && !param6 && !param7 && !_loc15_)
         {
            _loc23_ = clearSameKeyFrame(_loc23_);
         }
         return [_loc23_,_loc25_];
      }
      
      private static function changeFashion(param1:MovieClip, param2:int) : void
      {
         var _loc7_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc4_:String = null;
         var _loc5_:MovieClip = null;
         var _loc6_:String = "fashion_wq";
         _loc7_ = 0;
         while(_loc7_ < param1.numChildren)
         {
            _loc3_ = param1.getChildAt(_loc7_) as MovieClip;
            if(_loc3_)
            {
               _loc4_ = getQualifiedClassName(_loc3_);
               if(_loc4_.indexOf(_loc6_) > -1)
               {
                  _loc5_ = _loc3_.getChildByName("eff") as MovieClip;
                  if(_loc5_)
                  {
                     _loc5_.gotoAndStop(param2);
                  }
               }
            }
            _loc7_++;
         }
      }
      
      private static function clearSameKeyFrame(param1:Array) : Array
      {
         var _loc6_:int = 0;
         var _loc4_:BitmapData = null;
         var _loc2_:BitmapData = null;
         var _loc5_:Object = null;
         var _loc3_:String = null;
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            // 前槽可能已与更早的帧合并。此时才取最终引用，避免复用已释放的临时位图。
            if(param1[_loc6_ + 1] === HELD_FRAME)
            {
               param1[_loc6_ + 1] = _loc4_;
               _loc6_++;
               continue;
            }
            _loc2_ = param1[_loc6_ + 1];
            if(_loc2_)
            {
               // 仅提前排除确定不同的相邻帧。复用仍需原始逐像素比较返回 0。
               var midX:int = _loc4_.width >> 1;
               var midY:int = _loc4_.height >> 1;
               if(_loc4_.width != _loc2_.width || _loc4_.height != _loc2_.height ||
                  _loc4_.getPixel32(midX,midY) != _loc2_.getPixel32(midX,midY) ||
                  _loc4_.getPixel32(midX >> 1,midY) != _loc2_.getPixel32(midX >> 1,midY) ||
                  _loc4_.getPixel32(midX,midY >> 1) != _loc2_.getPixel32(midX,midY >> 1))
               {
                  _loc6_++;
                  continue;
               }
               _loc5_ = _loc4_.compare(_loc2_);
               _loc3_ = typeof _loc5_;
               if(_loc3_ == "number" && _loc5_ == 0)
               {
                  _loc2_.dispose();
                  param1[_loc6_ + 1] = _loc4_;
               }
            }
            _loc6_++;
         }
         return param1;
      }
      
      public static function mattingPNG(param1:BitmapData) : BitmapData
      {
         var _loc2_:Rectangle = param1.getColorBoundsRect(4278190080,0,false);
         var _loc3_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height);
         _loc3_.copyPixels(param1,_loc2_,new Point());
         param1.dispose();
         return _loc3_;
      }
   }
}

