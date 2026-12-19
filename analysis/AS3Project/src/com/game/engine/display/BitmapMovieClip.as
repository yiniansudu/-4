package com.game.engine.display
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.animation.IAnimatableControl;
   import com.game.engine.textures.Texture;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   
   public class BitmapMovieClip extends Bitmap implements IAnimatable, IAnimatableControl
   {
      
      private var _ts:Vector.<Texture>;
      
      private var bps:Vector.<Bitmap>;
      
      private var _lastBp:Bitmap;
      
      private var _bd:BitmapData;
      
      private var by:ByteArray;
      
      private var _playing:Boolean = true;
      
      private var _fps:int;
      
      private var _perTime:Number;
      
      private var _currentTime:Number = 0;
      
      private var _currentFrame:int;
      
      private var _prevFrame:int = -1;
      
      private var _loop:Boolean = true;
      
      private var _tsLen:uint;
      
      public var enabled:Boolean = true;
      
      private var totalTime:Number;
      
      private var isMul:Boolean;
      
      public function BitmapMovieClip(param1:Vector.<Texture>, param2:int = 30)
      {
         super();
         this.fps = param2;
         _ts = param1;
         _tsLen = param1.length;
         if(_ts.length == 0)
         {
            enabled = false;
         }
         this.totalTime = Math.round(_ts.length * 1000 / 30);
         this.isMul = true;
      }
      
      public function get ts() : Vector.<Texture>
      {
         return _ts;
      }
      
      public function set ts(param1:Vector.<Texture>) : void
      {
         _ts = param1;
      }
      
      public function get tsLen() : uint
      {
         return _tsLen;
      }
      
      public function play() : void
      {
         _playing = true;
         render();
      }
      
      public function stop() : void
      {
         _playing = false;
      }
      
      public function gotoAndStop(param1:int) : void
      {
         _currentTime = _perTime * param1 * 1000;
         advanceTime(0);
         stop();
      }
      
      public function advanceTime(param1:Number) : void
      {
         if(!_playing || _tsLen <= 0)
         {
            if(_ts.length == 0)
            {
               enabled = false;
            }
            return;
         }
         _currentTime += param1;
         if(_currentTime >= _tsLen * _perTime * 1000)
         {
            if(!loop)
            {
               _currentFrame = _tsLen - 1;
               render();
               stop();
               dispatchEvent(new Event("complete",true));
               return;
            }
            while(_currentTime >= _tsLen * _perTime * 1000)
            {
               _currentTime -= _tsLen * _perTime * 1000;
            }
         }
         _currentFrame = _currentTime / (_perTime * 1000);
         if(_currentFrame != _prevFrame)
         {
            render();
            _prevFrame = _currentFrame;
         }
      }
      
      private function render() : void
      {
         if(!_ts.length)
         {
            return;
         }
         bitmapData = _ts[_currentFrame].bd;
      }
      
      public function get currentTexture() : Texture
      {
         return _ts[_currentFrame];
      }
      
      public function updatePosition() : void
      {
         var _loc2_:Point = null;
         var _loc1_:int = _currentFrame;
         if(_loc1_ == 0)
         {
         }
         if(_ts.length > 0)
         {
            _loc2_ = _ts[_loc1_].pivot;
            this.x = _loc2_.x;
            this.y = _loc2_.y;
         }
      }
      
      public function pause() : void
      {
         _playing = false;
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         _playing = true;
         _currentTime = _perTime * param1 * 1000;
         advanceTime(0);
      }
      
      public function gotoFrame(param1:int) : void
      {
         _currentTime = _perTime * param1 * 1000;
      }
      
      public function destroy() : void
      {
         _playing = false;
         bitmapData = null;
      }
      
      public function set fps(param1:int) : void
      {
         _fps = param1;
         _perTime = 1 / _fps;
      }
      
      public function get loop() : Boolean
      {
         return _loop;
      }
      
      public function set loop(param1:Boolean) : void
      {
         _loop = param1;
      }
      
      public function get currentFrame() : int
      {
         return _currentFrame;
      }
      
      public function get currentTime() : int
      {
         return _currentTime;
      }
      
      public function isComplete() : Boolean
      {
         if(_currentFrame >= _tsLen - 1)
         {
            return true;
         }
         return false;
      }
   }
}

