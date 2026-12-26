package dragonBones.cache
{
   import dragonBones.objects.AnimationData;
   import dragonBones.objects.ArmatureData;
   import dragonBones.objects.SlotData;
   import dragonBones.objects.TransformTimeline;

   public class AnimationCache
   {

      public var name:String;

      public var slotTimelineCacheList:Vector.<SlotTimelineCache> = new Vector.<SlotTimelineCache>();

      public var slotTimelineCacheDic:Object = {};

      public var frameNum:int = 0;

      public function AnimationCache()
      {
         super();
      }

      public static function initWithAnimationData(param1:AnimationData, param2:ArmatureData) : AnimationCache
      {
         var _loc3_:String = null;
         var _loc4_:* = null;
         var _loc5_:SlotData = null;
         var _loc6_:SlotTimelineCache = null;
         var _loc7_:String = null;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:AnimationCache = new AnimationCache();
         _loc12_.name = param1.name;
         var _loc13_:Vector.<TransformTimeline> = param1.timelineList;
         _loc8_ = 0;
         _loc9_ = int(_loc13_.length);
         while(_loc8_ < _loc9_)
         {
            _loc3_ = _loc13_[_loc8_].name;
            _loc10_ = 0;
            _loc11_ = int(param2.slotDataList.length);
            while(_loc10_ < _loc11_)
            {
               _loc5_ = param2.slotDataList[_loc10_];
               _loc7_ = _loc5_.name;
               if(_loc5_.parent == _loc3_)
               {
                  if(_loc12_.slotTimelineCacheDic[_loc7_] == null)
                  {
                     _loc6_ = new SlotTimelineCache();
                     _loc6_.name = _loc7_;
                     _loc12_.slotTimelineCacheList.push(_loc6_);
                     _loc12_.slotTimelineCacheDic[_loc7_] = _loc6_;
                  }
               }
               _loc10_++;
            }
            _loc8_++;
         }
         return _loc12_;
      }

      public function initSlotTimelineCacheDic(param1:Object, param2:Object) : void
      {
         var _loc4_:SlotTimelineCache = null;
         var _loc3_:String = null;
         for each(_loc4_ in this.slotTimelineCacheDic)
         {
            _loc3_ = _loc4_.name;
            _loc4_.cacheGenerator = param1[_loc3_];
            _loc4_.currentFrameCache = param2[_loc3_];
         }
      }

      public function bindCacheUserSlotDic(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            (this.slotTimelineCacheDic[_loc2_] as SlotTimelineCache).bindCacheUser(param1[_loc2_]);
         }
      }

      public function addFrame() : void
      {
         var _loc1_:SlotTimelineCache = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.frameNum += 1;
         _loc2_ = 0;
         _loc3_ = int(this.slotTimelineCacheList.length);
         while(_loc2_ < _loc3_)
         {
            _loc1_ = this.slotTimelineCacheList[_loc2_];
            _loc1_.addFrame();
            _loc2_++;
         }
      }

      public function update(param1:Number) : void
      {
         var _loc2_:SlotTimelineCache = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = param1 * (this.frameNum - 1);
         _loc3_ = 0;
         _loc4_ = int(this.slotTimelineCacheList.length);
         while(_loc3_ < _loc4_)
         {
            _loc2_ = this.slotTimelineCacheList[_loc3_];
            _loc2_.update(_loc5_);
            _loc3_++;
         }
      }
   }
}
