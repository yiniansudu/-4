package com.game.engine.display
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.animation.IAnimatableControl;
   import com.game.engine.core.GameFrame;
   import com.game.engine.textures.Texture;
   import dragonBones.Armature;
   import dragonBones.animation.AnimationState;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import viewers.entitys.man.parts.WingEntity;
   
   public class BitmapSprite extends Sprite implements IAnimatable, IAnimatableControl
   {
      
      private var _bm:BitmapMovieClip;
      
      private var _playing:Boolean = true;
      
      private var _loop:Boolean = true;
      
      private var _deleted:Boolean = false;
      
      private var _bms:Vector.<BitmapMovieClip> = new Vector.<BitmapMovieClip>();
      
      private var _isComplete:Boolean;
      
      private var ts:Vector.<Texture>;
      
      public var playCompleteRemove:Boolean;
      
      private var _fps:int;
      
      private var _ar:Armature;
      
      protected var _ars:Vector.<Armature> = new Vector.<Armature>();
      
      protected var _otherDis:Array = [];
      
      private var _wing:WingEntity;
      
      public function BitmapSprite(param1:Vector.<Texture>, param2:int = 30)
      {
         super();
         this.ts = param1;
         _bm = new BitmapMovieClip(param1,param2);
         addChild(_bm);
         _bms.push(_bm);
         _bm.play();
         _bm.updatePosition();
      }
      
      public function get ar() : Armature
      {
         return _ar;
      }
      
      public function getArmatures() : Vector.<Armature>
      {
         return _ars;
      }
      
      public function get bm() : BitmapMovieClip
      {
         return _bm;
      }
      
      public function get fps() : int
      {
         return _fps;
      }
      
      public function set fps(param1:int) : void
      {
         _fps = param1;
         _bm.fps = param1;
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      public function add(param1:BitmapMovieClip) : void
      {
         _bms.push(param1);
         addChild(param1);
      }
      
      public function get currentFrame() : int
      {
         return _bm.currentFrame;
      }
      
      public function get totalFrame() : int
      {
         return _bm.tsLen;
      }
      
      public function SetSmoothing(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _bms.length)
         {
            _bms[_loc2_].smoothing = param1;
            _loc2_++;
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc6_:BitmapMovieClip = null;
         var _loc5_:int = 0;
         var _loc4_:Object = null;
         var _loc2_:DisplayObject = null;
         if(!_playing || _deleted)
         {
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < _bms.length)
         {
            _loc6_ = _bms[_loc7_];
            if(_loc6_ || _loc6_.enabled == false)
            {
               _loc6_.advanceTime(param1);
               if(_loc6_.enabled == false)
               {
                  return;
               }
               _loc6_.updatePosition();
               if(_loc6_.loop == false && _loc6_.isComplete())
               {
                  _playing = false;
                  _isComplete = true;
                  if(playCompleteRemove)
                  {
                     destroy();
                     return;
                  }
               }
            }
            _loc7_++;
         }
         _loc5_ = 0;
         while(_loc5_ < this.numChildren)
         {
            _loc4_ = this.getChildAt(_loc5_);
            if(_loc4_ is MovieClip)
            {
               MovieClip(_loc4_).gotoAndStop(currentFrame + 1);
            }
            _loc5_++;
         }
         if(this._ar)
         {
            this._ar.advanceTime(param1 / 1000);
         }
         var _loc3_:int = 0;
         if(this._ars)
         {
            while(_loc3_ < this._ars.length)
            {
               try
               {
                  this._ars[_loc3_].advanceTime(param1 / 1000);
               }
               catch(error:Error)
               {
                  error;
               }
               _loc3_++;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < this._otherDis.length)
         {
            _loc2_ = this._otherDis[_loc3_][0];
            if(_loc2_)
            {
               _loc2_.x = this._otherDis[_loc3_][1].x;
               _loc2_.y = this._otherDis[_loc3_][1].y;
               _loc2_.scaleX = this.scaleX;
            }
            _loc3_++;
         }
         if(_wing)
         {
            _wing.advanceTime(1,this);
         }
      }
      
      public function play() : void
      {
         _bm.play();
         GameFrame.juggler.add(this);
      }
      
      public function stop() : void
      {
         _bm.stop();
      }
      
      public function pause() : void
      {
         _bm.pause();
      }
      
      public function resume() : void
      {
         _playing = true;
         _isComplete = false;
         _bm.play();
      }
      
      public function gotoAndStop(param1:int) : void
      {
         var _loc3_:AnimationState = null;
         var _loc2_:int = 0;
         _loc3_ = null;
         _bm.gotoAndStop(param1);
         if(this._ar)
         {
            try
            {
               _loc3_ = this._ar.animation.lastAnimationState;
               _loc3_.setCurrentTime(param1 * 33 / 1000);
               _loc3_.stop();
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc2_ = 0;
               while(_loc2_ < this._ars.length)
               {
                  _loc3_ = this._ars[_loc2_].animation.lastAnimationState;
                  _loc3_.setCurrentTime(param1 * 33 / 1000);
                  _loc3_.stop();
                  _loc2_++;
               }
            }
            catch(error:Error)
            {
            }
         }
      }
      
      public function gotoAndPlay(param1:int) : void
      {
         var _loc3_:AnimationState = null;
         var _loc2_:int = 0;
         _loc3_ = null;
         _bm.gotoAndPlay(param1);
         if(this._ar)
         {
            try
            {
               _loc3_ = this._ar.animation.lastAnimationState;
               _loc3_.setCurrentTime(param1 * 33 / 1000);
               _loc3_.play();
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc2_ = 0;
               while(_loc2_ < this._ars.length)
               {
                  _loc3_ = this._ars[_loc2_].animation.lastAnimationState;
                  _loc3_.setCurrentTime(param1 * 33 / 1000);
                  _loc3_.play();
                  _loc2_++;
               }
            }
            catch(error:Error)
            {
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc5_:int = 0;
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         var _loc1_:DisplayObject = null;
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
         _deleted = true;
         _playing = false;
         _loc5_ = 0;
         while(_loc5_ < _bms.length)
         {
            _bms[_loc5_].destroy();
            _loc5_++;
         }
         var _loc4_:int = 0;
         while(_loc4_ < this.numChildren)
         {
            _loc2_ = this.getChildAt(_loc4_);
            if(this.contains(_loc2_))
            {
               this.removeChild(_loc2_);
            }
            if(_loc2_ is MovieClip)
            {
               MovieClip(_loc2_).stop();
            }
            _loc4_++;
         }
         if(this.parent && this.parent.contains(this))
         {
            this.parent.removeChild(this);
         }
         _loc3_ = 0;
         while(_loc3_ < this._otherDis.length)
         {
            _loc1_ = this._otherDis[_loc3_][0];
            if(_loc1_ && _loc1_.parent && _loc1_.parent.contains(_loc1_))
            {
               _loc1_.parent.removeChild(_loc1_);
            }
            _loc3_++;
         }
         this._otherDis.length = 0;
         if(this._ar)
         {
            this._ar = null;
         }
         if(this._ars)
         {
            this._ars = null;
         }
      }
      
      public function get loop() : Boolean
      {
         return _loop;
      }
      
      public function set loop(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         _loop = param1;
         _loc2_ = 0;
         while(_loc2_ < _bms.length)
         {
            _bms[_loc2_].loop = param1;
            _loc2_++;
         }
      }
      
      public function get deleted() : Boolean
      {
         return _deleted;
      }
      
      public function getCurrentTexture() : Texture
      {
         return _bm.currentTexture;
      }
      
      public function gotoFrame(param1:int) : void
      {
         var _loc3_:AnimationState = null;
         var _loc2_:int = 0;
         _loc3_ = null;
         _bm.gotoFrame(param1);
         if(this._ar)
         {
            try
            {
               _loc3_ = this._ar.animation.lastAnimationState;
               _loc3_.setCurrentTime(param1 * 33 / 1000);
            }
            catch(error:Error)
            {
            }
            try
            {
               _loc2_ = 0;
               while(_loc2_ < this._ars.length)
               {
                  _loc3_ = this._ars[_loc2_].animation.lastAnimationState;
                  _loc3_.setCurrentTime(param1 * 33 / 1000);
                  _loc2_++;
               }
            }
            catch(error:Error)
            {
            }
         }
      }
      
      public function addArmature(param1:Armature) : void
      {
         this._ar = param1;
      }
      
      public function addArmatures(param1:Armature) : void
      {
         this._ars.push(param1);
      }
      
      public function addOtherDisplay(param1:DisplayObject, param2:DisplayObjectContainer) : void
      {
         this._otherDis.push([param1,param2]);
      }
      
      public function addWing(param1:WingEntity) : void
      {
         _wing = param1;
      }
   }
}

