package dragonBones.cache
{
   import dragonBones.core.IAnimationState;
   import dragonBones.core.ICacheUser;
   import dragonBones.core.ICacheableArmature;
   import dragonBones.core.dragonBones_internal;
   import dragonBones.objects.AnimationData;
   import dragonBones.objects.ArmatureData;

   use namespace dragonBones_internal;

   public class AnimationCacheManager
   {

      public var cacheGeneratorArmature:ICacheableArmature;

      public var armatureData:ArmatureData;

      public var frameRate:Number;

      public var animationCacheDic:Object = {};

      public var slotFrameCacheDic:Object = {};

      public function AnimationCacheManager()
      {
         super();
      }

      public static function initWithArmatureData(param1:ArmatureData, param2:Number = 0) : AnimationCacheManager
      {
         var _loc3_:AnimationData = null;
         var _loc4_:AnimationCacheManager = new AnimationCacheManager();
         _loc4_.armatureData = param1;
         if(param2 <= 0)
         {
            _loc3_ = param1.animationDataList[0];
            if(_loc3_)
            {
               _loc4_.frameRate = _loc3_.frameRate;
            }
         }
         else
         {
            _loc4_.frameRate = param2;
         }
         return _loc4_;
      }

      public function initAllAnimationCache() : void
      {
         var _loc1_:AnimationData = null;
         for each(_loc1_ in this.armatureData.animationDataList)
         {
            this.animationCacheDic[_loc1_.name] = AnimationCache.initWithAnimationData(_loc1_,this.armatureData);
         }
      }

      public function initAnimationCache(param1:String) : void
      {
         this.animationCacheDic[param1] = AnimationCache.initWithAnimationData(this.armatureData.getAnimationData(param1),this.armatureData);
      }

      public function bindCacheUserArmatures(param1:Array) : void
      {
         var _loc2_:ICacheableArmature = null;
         for each(_loc2_ in param1)
         {
            this.bindCacheUserArmature(_loc2_);
         }
      }

      public function bindCacheUserArmature(param1:ICacheableArmature) : void
      {
         var _loc2_:ICacheUser = null;
         param1.getAnimation().animationCacheManager = this;
         var _loc3_:Object = param1.getSlotDic();
         for each(_loc2_ in _loc3_)
         {
            _loc2_.frameCache = this.slotFrameCacheDic[_loc2_.name];
         }
      }

      public function setCacheGeneratorArmature(param1:ICacheableArmature) : void
      {
         var _loc4_:AnimationCache = null;
         var _loc2_:ICacheUser = null;
         this.cacheGeneratorArmature = param1;
         var _loc3_:Object = param1.getSlotDic();
         for each(_loc2_ in param1.getSlotDic())
         {
            this.slotFrameCacheDic[_loc2_.name] = new SlotFrameCache();
         }
         for each(_loc4_ in this.animationCacheDic)
         {
            _loc4_.initSlotTimelineCacheDic(_loc3_,this.slotFrameCacheDic);
         }
      }

      public function generateAllAnimationCache(param1:Boolean) : void
      {
         var _loc2_:AnimationCache = null;
         for each(_loc2_ in this.animationCacheDic)
         {
            this.generateAnimationCache(_loc2_.name,param1);
         }
      }

      public function generateAnimationCache(param1:String, param2:Boolean) : void
      {
         var _loc3_:Number = NaN;
         var _loc4_:Boolean = this.cacheGeneratorArmature.enableCache;
         this.cacheGeneratorArmature.enableCache = false;
         var _loc5_:AnimationCache = this.animationCacheDic[param1];
         if(!_loc5_)
         {
            return;
         }
         var _loc6_:IAnimationState = this.cacheGeneratorArmature.getAnimation().animationState;
         var _loc7_:Number = 1 / this.frameRate;
         if(param2)
         {
            this.cacheGeneratorArmature.getAnimation().gotoAndPlay(param1,0,-1,0);
         }
         else
         {
            this.cacheGeneratorArmature.getAnimation().gotoAndPlay(param1,0,-1,1);
         }
         var _loc8_:Boolean = this.cacheGeneratorArmature.enableEventDispatch;
         this.cacheGeneratorArmature.enableEventDispatch = false;
         do
         {
            _loc3_ = _loc6_.progress;
            this.cacheGeneratorArmature.advanceTime(_loc7_);
            _loc5_.addFrame();
         }
         while(_loc6_.progress >= _loc3_ && _loc6_.progress < 1);
         this.cacheGeneratorArmature.enableEventDispatch = _loc8_;
         this.resetCacheGeneratorArmature();
         this.cacheGeneratorArmature.enableCache = _loc4_;
      }

      public function resetCacheGeneratorArmature() : void
      {
         this.cacheGeneratorArmature.resetAnimation();
      }

      public function getAnimationCache(param1:String) : AnimationCache
      {
         return this.animationCacheDic[param1];
      }
   }
}
