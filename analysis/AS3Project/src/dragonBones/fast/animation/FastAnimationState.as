package dragonBones.fast.animation
{
   import dragonBones.cache.AnimationCache;
   import dragonBones.core.IAnimationState;
   import dragonBones.core.dragonBones_internal;
   import dragonBones.events.AnimationEvent;
   import dragonBones.fast.FastArmature;
   import dragonBones.fast.FastBone;
   import dragonBones.fast.FastSlot;
   import dragonBones.objects.AnimationData;
   import dragonBones.objects.Frame;
   import dragonBones.objects.SlotTimeline;
   import dragonBones.objects.TransformTimeline;
   
   use namespace dragonBones_internal;
   
   public class FastAnimationState implements IAnimationState
   {
      
      public var animationCache:AnimationCache;
      
      public var autoTween:Boolean;
      
      private var _progress:Number;
      
      dragonBones_internal var _armature:FastArmature;
      
      private var _boneTimelineStateList:Vector.<FastBoneTimelineState> = new Vector.<FastBoneTimelineState>();
      
      private var _slotTimelineStateList:Vector.<FastSlotTimelineState> = new Vector.<FastSlotTimelineState>();
      
      public var animationData:AnimationData;
      
      public var name:String;
      
      private var _time:Number;
      
      private var _currentFrameIndex:int;
      
      private var _currentFramePosition:int;
      
      private var _currentFrameDuration:int;
      
      private var _currentPlayTimes:int;
      
      private var _totalTime:int;
      
      private var _currentTime:int;
      
      private var _lastTime:int;
      
      private var _isComplete:Boolean;
      
      private var _isPlaying:Boolean;
      
      private var _timeScale:Number;
      
      private var _playTimes:int;
      
      private var _fading:Boolean = false;
      
      private var _listenCompleteEvent:Boolean;
      
      private var _listenLoopCompleteEvent:Boolean;
      
      dragonBones_internal var _fadeTotalTime:Number;
      
      public function FastAnimationState()
      {
         super();
      }
      
      public function dispose() : void
      {
         resetTimelineStateList();
         _armature = null;
      }
      
      public function play() : FastAnimationState
      {
         _isPlaying = true;
         return this;
      }
      
      public function stop() : FastAnimationState
      {
         _isPlaying = false;
         return this;
      }
      
      public function setCurrentTime(param1:Number) : FastAnimationState
      {
         if(param1 < 0 || isNaN(param1))
         {
            param1 = 0;
         }
         _time = param1;
         _currentTime = _time * 1000;
         return this;
      }
      
      dragonBones_internal function resetTimelineStateList() : void
      {
         var _loc1_:int = int(_boneTimelineStateList.length);
         while(_loc1_--)
         {
            FastBoneTimelineState.returnObject(_boneTimelineStateList[_loc1_]);
         }
         _boneTimelineStateList.length = 0;
         _loc1_ = int(_slotTimelineStateList.length);
         while(_loc1_--)
         {
            FastSlotTimelineState.returnObject(_slotTimelineStateList[_loc1_]);
         }
         _slotTimelineStateList.length = 0;
         name = null;
      }
      
      dragonBones_internal function fadeIn(param1:AnimationData, param2:Number, param3:Number, param4:Number) : void
      {
         animationData = param1;
         name = animationData.name;
         _totalTime = animationData.duration;
         autoTween = param1.autoTween;
         setTimeScale(param3);
         setPlayTimes(param2);
         _isComplete = false;
         _currentFrameIndex = -1;
         _currentPlayTimes = -1;
         if(Math.round(_totalTime * animationData.frameRate * 0.001) < 2)
         {
            _currentTime = _totalTime;
         }
         else
         {
            _currentTime = -1;
         }
         _fadeTotalTime = param4 * _timeScale;
         _fading = _fadeTotalTime > 0;
         _isPlaying = true;
         _listenCompleteEvent = _armature.hasEventListener("complete");
         if(this._armature.enableCache && animationCache && _fading && _boneTimelineStateList)
         {
            updateTransformTimeline(progress);
         }
         _time = 0;
         _progress = 0;
         updateTimelineStateList();
         hideBones();
      }
      
      dragonBones_internal function updateTimelineStateList() : void
      {
         var _loc2_:String = null;
         var _loc4_:FastBone = null;
         var _loc7_:FastBoneTimelineState = null;
         var _loc6_:FastSlot = null;
         var _loc5_:FastSlotTimelineState = null;
         resetTimelineStateList();
         for each(var _loc3_:TransformTimeline in animationData.timelineList)
         {
            _loc2_ = _loc3_.name;
            _loc4_ = _armature.getBone(_loc2_);
            if(_loc4_)
            {
               _loc7_ = FastBoneTimelineState.borrowObject();
               _loc7_.fadeIn(_loc4_,this,_loc3_);
               _boneTimelineStateList.push(_loc7_);
            }
         }
         for each(var _loc1_:SlotTimeline in animationData.slotTimelineList)
         {
            _loc2_ = _loc1_.name;
            _loc6_ = _armature.getSlot(_loc2_);
            if(_loc6_ && _loc6_.displayList.length > 0)
            {
               _loc5_ = FastSlotTimelineState.borrowObject();
               _loc5_.fadeIn(_loc6_,this,_loc1_);
               _slotTimelineStateList.push(_loc5_);
            }
         }
      }
      
      dragonBones_internal function advanceTime(param1:Number) : void
      {
         param1 *= _timeScale;
         if(_fading)
         {
            _time += param1;
            _progress = _time / _fadeTotalTime;
            if(progress >= 1)
            {
               _progress = 0;
               _time = 0;
               _fading = false;
            }
         }
         if(_fading)
         {
            for each(var _loc3_:FastBoneTimelineState in _boneTimelineStateList)
            {
               _loc3_.updateFade(progress);
            }
            for each(var _loc2_:FastSlotTimelineState in _slotTimelineStateList)
            {
               _loc2_.updateFade(progress);
            }
         }
         else
         {
            advanceTimelinesTime(param1);
         }
      }
      
      private function advanceTimelinesTime(param1:Number) : void
      {
         var _loc5_:AnimationEvent = null;
         if(_isPlaying)
         {
            _time += param1;
         }
         var _loc6_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc8_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc7_:int = 0;
         var _loc2_:int = _time * 1000;
         if(_playTimes == 0 || _loc2_ < _playTimes * _totalTime)
         {
            _loc3_ = false;
            _progress = _loc2_ / _totalTime;
            _loc7_ = int(Math.ceil(progress) || 1);
            _progress -= Math.floor(progress);
            _loc2_ %= _totalTime;
         }
         else
         {
            _loc7_ = _playTimes;
            _loc2_ = _totalTime;
            _loc3_ = true;
            _progress = 1;
         }
         _isComplete = _loc3_;
         if(this.isUseCache())
         {
            animationCache.update(progress);
         }
         else
         {
            updateTransformTimeline(progress);
         }
         if(_currentTime != _loc2_)
         {
            if(_currentPlayTimes != _loc7_)
            {
               if(_currentPlayTimes > 0 && _loc7_ > 1)
               {
                  _loc4_ = true;
               }
               _currentPlayTimes = _loc7_;
            }
            if(_currentTime < 0)
            {
               _loc6_ = true;
            }
            if(_isComplete)
            {
               _loc8_ = true;
            }
            _lastTime = _currentTime;
            _currentTime = _loc2_;
            updateMainTimeline(_loc3_);
         }
         if(_loc6_)
         {
            if(_armature.hasEventListener("start"))
            {
               _loc5_ = new AnimationEvent("start");
               _loc5_.animationState = this;
               _armature.addEvent(_loc5_);
            }
         }
         if(_loc8_)
         {
            if(_armature.hasEventListener("complete"))
            {
               _loc5_ = new AnimationEvent("complete");
               _loc5_.animationState = this;
               _armature.addEvent(_loc5_);
            }
         }
         else if(_loc4_)
         {
            if(_armature.hasEventListener("loopComplete"))
            {
               _loc5_ = new AnimationEvent("loopComplete");
               _loc5_.animationState = this;
               _armature.addEvent(_loc5_);
            }
         }
      }
      
      private function updateTransformTimeline(param1:Number) : void
      {
         var _loc3_:FastBoneTimelineState = null;
         var _loc2_:FastSlotTimelineState = null;
         var _loc4_:int = int(_boneTimelineStateList.length);
         if(_isComplete)
         {
            while(_loc4_--)
            {
               _loc3_ = _boneTimelineStateList[_loc4_];
               _loc3_.update(param1);
               _isComplete = _loc3_._isComplete && _isComplete;
            }
            _loc4_ = int(_slotTimelineStateList.length);
            while(_loc4_--)
            {
               _loc2_ = _slotTimelineStateList[_loc4_];
               _loc2_.update(param1);
               _isComplete = _loc2_._isComplete && _isComplete;
            }
         }
         else
         {
            while(_loc4_--)
            {
               _loc3_ = _boneTimelineStateList[_loc4_];
               _loc3_.update(param1);
            }
            _loc4_ = int(_slotTimelineStateList.length);
            while(_loc4_--)
            {
               _loc2_ = _slotTimelineStateList[_loc4_];
               _loc2_.update(param1);
            }
         }
      }
      
      private function updateMainTimeline(param1:Boolean) : void
      {
         var _loc2_:Frame = null;
         var _loc5_:Frame = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Vector.<Frame> = animationData.frameList;
         if(_loc4_.length > 0)
         {
            _loc6_ = 0;
            _loc3_ = int(animationData.frameList.length);
            while(_loc6_ < _loc3_)
            {
               if(_currentFrameIndex < 0)
               {
                  _currentFrameIndex = 0;
               }
               else
               {
                  if(!(_currentTime < _currentFramePosition || _currentTime >= _currentFramePosition + _currentFrameDuration || _currentTime < _lastTime))
                  {
                     break;
                  }
                  _lastTime = _currentTime;
                  _currentFrameIndex = _currentFrameIndex + 1;
                  if(_currentFrameIndex >= _loc4_.length)
                  {
                     if(param1)
                     {
                        _currentFrameIndex = _currentFrameIndex - 1;
                        break;
                     }
                     _currentFrameIndex = 0;
                  }
               }
               _loc5_ = _loc4_[_currentFrameIndex];
               if(_loc2_)
               {
                  _armature.arriveAtFrame(_loc2_,this);
               }
               _currentFrameDuration = _loc5_.duration;
               _currentFramePosition = _loc5_.position;
               _loc2_ = _loc5_;
               _loc6_++;
            }
            if(_loc5_)
            {
               _armature.arriveAtFrame(_loc5_,this);
            }
         }
      }
      
      private function hideBones() : void
      {
         var _loc2_:FastBone = null;
         var _loc4_:FastSlot = null;
         for each(var _loc1_:String in animationData.hideTimelineNameMap)
         {
            _loc2_ = _armature.getBone(_loc1_);
            if(_loc2_)
            {
               _loc2_.hideSlots();
            }
         }
         for each(var _loc3_:String in animationData.hideSlotTimelineNameMap)
         {
            _loc4_ = _armature.getSlot(_loc3_);
            if(_loc4_)
            {
               _loc4_.resetToOrigin();
            }
         }
      }
      
      public function setTimeScale(param1:Number) : FastAnimationState
      {
         if(isNaN(param1) || param1 == Infinity)
         {
            param1 = 1;
         }
         _timeScale = param1;
         return this;
      }
      
      public function setPlayTimes(param1:int) : FastAnimationState
      {
         if(Math.round(_totalTime * 0.001 * animationData.frameRate) < 2)
         {
            _playTimes = 1;
         }
         else
         {
            _playTimes = param1;
         }
         return this;
      }
      
      public function get playTimes() : int
      {
         return _playTimes;
      }
      
      public function get currentPlayTimes() : int
      {
         return _currentPlayTimes < 0 ? 0 : _currentPlayTimes;
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      public function get isPlaying() : Boolean
      {
         return _isPlaying && !_isComplete;
      }
      
      public function get totalTime() : Number
      {
         return _totalTime * 0.001;
      }
      
      public function get currentTime() : Number
      {
         return _currentTime < 0 ? 0 : _currentTime * 0.001;
      }
      
      public function isUseCache() : Boolean
      {
         return _armature.enableCache && animationCache && !_fading;
      }
      
      public function get progress() : Number
      {
         return _progress;
      }
   }
}

