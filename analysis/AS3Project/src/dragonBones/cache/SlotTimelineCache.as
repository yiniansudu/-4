package dragonBones.cache
{
   import dragonBones.core.ISlotCacheGenerator;
   import dragonBones.utils.ColorTransformUtil;

   public class SlotTimelineCache extends TimelineCache
   {

      public var cacheGenerator:ISlotCacheGenerator;

      public function SlotTimelineCache()
      {
         super();
      }

      override public function addFrame() : void
      {
         var _loc1_:SlotFrameCache = null;
         _loc1_ = new SlotFrameCache();
         _loc1_.globalTransform.copy(this.cacheGenerator.global);
         _loc1_.globalTransformMatrix.copyFrom(this.cacheGenerator.globalTransformMatrix);
         if(this.cacheGenerator.colorChanged)
         {
            _loc1_.colorTransform = ColorTransformUtil.cloneColor(this.cacheGenerator.colorTransform);
         }
         _loc1_.displayIndex = this.cacheGenerator.displayIndex;
         frameCacheList.push(_loc1_);
      }
   }
}
