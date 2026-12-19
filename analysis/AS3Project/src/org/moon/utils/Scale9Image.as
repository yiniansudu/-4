package org.moon.utils
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class Scale9Image extends Bitmap
   {
      
      private static var _bitmap:Bitmap;
      
      protected var _originalBitmap:BitmapData;
      
      protected var _scale9Grid:Rectangle = null;
      
      public function Scale9Image(param1:Object, param2:String = "auto", param3:Boolean = true, param4:Rectangle = null)
      {
         var _loc5_:BitmapData = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         if(param1 is Bitmap)
         {
            _loc5_ = Bitmap(param1).bitmapData;
         }
         else if(param1 is BitmapData)
         {
            _loc5_ = param1 as BitmapData;
         }
         else
         {
            _loc5_ = new BitmapData(param1.width,param1.height,true,16777215);
            _loc5_.draw(param1 as DisplayObject);
         }
         super(_loc5_,param2,param3);
         _originalBitmap = _loc5_.clone();
         if(param4 == null)
         {
            _loc7_ = _loc5_.width / 3;
            _loc6_ = _loc5_.height / 3;
            scale9Grid = new Rectangle(_loc7_,_loc6_,_loc7_,_loc6_);
         }
         else
         {
            scale9Grid = param4;
         }
      }
      
      public static function createBitmap(param1:int = 50, param2:Number = 20, param3:uint = 0, param4:Number = 0.5, param5:uint = 16777164, param6:Number = 0.5, param7:Number = 1) : Bitmap
      {
         var _loc8_:Sprite = new Sprite();
         _loc8_.graphics.lineStyle(param7,param5,param6);
         _loc8_.graphics.beginFill(param3,param4);
         _loc8_.graphics.drawRoundRect(0,0,param1,param1,param2,param2);
         _loc8_.graphics.endFill();
         var _loc9_:BitmapData = new BitmapData(param1 + 1,param1 + 1,true,0);
         _loc9_.draw(_loc8_);
         _bitmap = new Bitmap(_loc9_);
         _bitmap.smoothing = true;
         return _bitmap;
      }
      
      override public function set bitmapData(param1:BitmapData) : void
      {
         _originalBitmap = param1.clone();
         if(_scale9Grid != null)
         {
            if(!validGrid(_scale9Grid))
            {
               _scale9Grid = null;
            }
            setSize(param1.width,param1.height);
         }
         else
         {
            assignBitmapData(_originalBitmap.clone());
         }
      }
      
      override public function set width(param1:Number) : void
      {
         if(param1 != width)
         {
            setSize(param1,height);
         }
      }
      
      override public function set height(param1:Number) : void
      {
         if(param1 != height)
         {
            setSize(width,param1);
         }
      }
      
      override public function set scale9Grid(param1:Rectangle) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         if(_scale9Grid == null && param1 != null || _scale9Grid != null && !_scale9Grid.equals(param1))
         {
            if(param1 == null)
            {
               _loc2_ = width;
               _loc3_ = height;
               _scale9Grid = null;
               assignBitmapData(_originalBitmap.clone());
               setSize(_loc2_,_loc3_);
            }
            else
            {
               if(!validGrid(param1))
               {
                  throw new Error("#001 - The _scale9Grid does not match the original BitmapData");
               }
               _scale9Grid = param1.clone();
               resizeBitmap(width,height);
               scaleX = 1;
               scaleY = 1;
            }
         }
      }
      
      private function assignBitmapData(param1:BitmapData) : void
      {
         super.bitmapData.dispose();
         super.bitmapData = param1;
      }
      
      private function validGrid(param1:Rectangle) : Boolean
      {
         return param1.right <= _originalBitmap.width && param1.bottom <= _originalBitmap.height;
      }
      
      override public function get scale9Grid() : Rectangle
      {
         return _scale9Grid;
      }
      
      public function setSize(param1:Number, param2:Number) : void
      {
         if(_scale9Grid == null)
         {
            super.width = param1;
            super.height = param2;
         }
         else
         {
            param1 = Math.max(param1,_originalBitmap.width - _scale9Grid.width);
            param2 = Math.max(param2,_originalBitmap.height - _scale9Grid.height);
            resizeBitmap(param1,param2);
         }
      }
      
      public function getOriginalBitmapData() : BitmapData
      {
         return _originalBitmap;
      }
      
      protected function resizeBitmap(param1:Number, param2:Number) : void
      {
         var _loc8_:Rectangle = null;
         var _loc3_:Rectangle = null;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:BitmapData = new BitmapData(param1,param2,true,0);
         var _loc12_:Array = [0,_scale9Grid.top,_scale9Grid.bottom,_originalBitmap.height];
         var _loc6_:Array = [0,_scale9Grid.left,_scale9Grid.right,_originalBitmap.width];
         var _loc4_:Array = [0,_scale9Grid.top,param2 - (_originalBitmap.height - _scale9Grid.bottom),param2];
         var _loc11_:Array = [0,_scale9Grid.left,param1 - (_originalBitmap.width - _scale9Grid.right),param1];
         var _loc7_:Matrix = new Matrix();
         _loc10_ = 0;
         while(_loc10_ < 3)
         {
            _loc9_ = 0;
            while(_loc9_ < 3)
            {
               _loc8_ = new Rectangle(_loc6_[_loc10_],_loc12_[_loc9_],_loc6_[_loc10_ + 1] - _loc6_[_loc10_],_loc12_[_loc9_ + 1] - _loc12_[_loc9_]);
               _loc3_ = new Rectangle(_loc11_[_loc10_],_loc4_[_loc9_],_loc11_[_loc10_ + 1] - _loc11_[_loc10_],_loc4_[_loc9_ + 1] - _loc4_[_loc9_]);
               _loc7_.identity();
               _loc7_.a = _loc3_.width / _loc8_.width;
               _loc7_.d = _loc3_.height / _loc8_.height;
               _loc7_.tx = _loc3_.x - _loc8_.x * _loc7_.a;
               _loc7_.ty = _loc3_.y - _loc8_.y * _loc7_.d;
               _loc5_.draw(_originalBitmap,_loc7_,null,null,_loc3_,smoothing);
               _loc9_++;
            }
            _loc10_++;
         }
         assignBitmapData(_loc5_);
      }
   }
}

