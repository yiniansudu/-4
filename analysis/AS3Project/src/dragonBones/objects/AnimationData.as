package dragonBones.objects
{
   public final class AnimationData extends Timeline
   {
      
      public var name:String;
      
      public var frameRate:uint;
      
      public var fadeTime:Number;
      
      public var playTimes:int;
      
      public var tweenEasing:Number;
      
      public var autoTween:Boolean;
      
      public var lastFrameDuration:int;
      
      public var hideTimelineNameMap:Vector.<String>;
      
      public var hideSlotTimelineNameMap:Vector.<String>;
      
      private var _timelineList:Vector.<TransformTimeline>;
      
      private var _slotTimelineList:Vector.<SlotTimeline>;
      
      public function AnimationData()
      {
         super();
         fadeTime = 0;
         playTimes = 0;
         autoTween = true;
         tweenEasing = NaN;
         hideTimelineNameMap = new Vector.<String>();
         hideTimelineNameMap.fixed = true;
         hideSlotTimelineNameMap = new Vector.<String>();
         hideSlotTimelineNameMap.fixed = true;
         _timelineList = new Vector.<TransformTimeline>();
         _timelineList.fixed = true;
         _slotTimelineList = new Vector.<SlotTimeline>();
         _slotTimelineList.fixed = true;
      }
      
      public function get timelineList() : Vector.<TransformTimeline>
      {
         return _timelineList;
      }
      
      public function get slotTimelineList() : Vector.<SlotTimeline>
      {
         return _slotTimelineList;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         hideTimelineNameMap.fixed = false;
         hideTimelineNameMap.length = 0;
         hideTimelineNameMap = null;
         _timelineList.fixed = false;
         for each(var _loc2_:TransformTimeline in _timelineList)
         {
            _loc2_.dispose();
         }
         _timelineList.fixed = false;
         _timelineList.length = 0;
         _timelineList = null;
         _slotTimelineList.fixed = false;
         for each(var _loc1_:SlotTimeline in _slotTimelineList)
         {
            _loc1_.dispose();
         }
         _slotTimelineList.fixed = false;
         _slotTimelineList.length = 0;
         _slotTimelineList = null;
      }
      
      public function getTimeline(param1:String) : TransformTimeline
      {
         var _loc2_:int = int(_timelineList.length);
         while(_loc2_--)
         {
            if(_timelineList[_loc2_].name == param1)
            {
               return _timelineList[_loc2_];
            }
         }
         return null;
      }
      
      public function addTimeline(param1:TransformTimeline) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(_timelineList.indexOf(param1) < 0)
         {
            _timelineList.fixed = false;
            _timelineList[_timelineList.length] = param1;
            _timelineList.fixed = true;
         }
      }
      
      public function getSlotTimeline(param1:String) : SlotTimeline
      {
         var _loc2_:int = int(_slotTimelineList.length);
         while(_loc2_--)
         {
            if(_slotTimelineList[_loc2_].name == param1)
            {
               return _slotTimelineList[_loc2_];
            }
         }
         return null;
      }
      
      public function addSlotTimeline(param1:SlotTimeline) : void
      {
         if(!param1)
         {
            throw new ArgumentError();
         }
         if(_slotTimelineList.indexOf(param1) < 0)
         {
            _slotTimelineList.fixed = false;
            _slotTimelineList[_slotTimelineList.length] = param1;
            _slotTimelineList.fixed = true;
         }
      }
   }
}

