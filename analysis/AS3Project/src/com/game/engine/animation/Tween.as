package com.game.engine.animation
{
   import com.game.engine.core.GameFrame;
   
   public class Tween implements IAnimatable
   {
      
      private var mTarget:Object;
      
      private var mProperties:Vector.<String>;
      
      private var mStartValues:Vector.<Number>;
      
      private var mEndValues:Vector.<Number>;
      
      private var totalTime:Number;
      
      private var currentTime:Number;
      
      public var onComplete:Function;
      
      public var onEnter:Function;
      
      public function Tween(param1:*, param2:Number)
      {
         super();
         this.totalTime = param2;
         this.mTarget = param1;
         mProperties = new Vector.<String>();
         mStartValues = new Vector.<Number>();
         mEndValues = new Vector.<Number>();
         currentTime = 0;
      }
      
      public function scaleToX(param1:Number) : void
      {
         animate("scaleX",param1);
      }
      
      public function scaleToY(param1:Number) : void
      {
         animate("scaleY",param1);
      }
      
      public function animate(param1:String, param2:Number) : void
      {
         if(mTarget == null)
         {
            return;
         }
         mProperties.push(param1);
         mStartValues.push(NaN);
         mEndValues.push(param2);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc7_:int = 0;
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = NaN;
         currentTime += param1;
         var _loc6_:int = int(mStartValues.length);
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            if(isNaN(mStartValues[_loc7_]))
            {
               mStartValues[_loc7_] = mTarget[mProperties[_loc7_]] as Number;
            }
            _loc3_ = mStartValues[_loc7_];
            _loc2_ = mEndValues[_loc7_];
            _loc4_ = _loc2_ - _loc3_;
            _loc5_ = _loc3_ + _loc4_ * (currentTime / totalTime);
            mTarget[mProperties[_loc7_]] = _loc5_;
            _loc7_++;
         }
         if(onEnter != null)
         {
            onEnter.call(null,this);
         }
         if(currentTime >= totalTime)
         {
            GameFrame.juggler.remove(this);
            if(onComplete != null)
            {
               onComplete.call();
            }
         }
      }
   }
}

