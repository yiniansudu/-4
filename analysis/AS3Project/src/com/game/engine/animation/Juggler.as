package com.game.engine.animation
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class Juggler implements IAnimatable
   {
      
      private var _animatables:Vector.<IAnimatable>;
      
      public function Juggler()
      {
         super();
         _animatables = new Vector.<IAnimatable>();
      }
      
      public function add(param1:IAnimatable) : void
      {
         var _loc2_:EventDispatcher = null;
         if(param1 != null && _animatables.indexOf(param1) == -1)
         {
            _animatables.push(param1);
            _loc2_ = param1 as EventDispatcher;
            if(_loc2_)
            {
               _loc2_.addEventListener("clear",onRemove);
            }
         }
      }
      
      protected function onRemove(param1:Event) : void
      {
         remove(param1.target as IAnimatable);
      }
      
      public function delayCall(param1:Function, param2:Number, ... rest) : DelayedCall
      {
         if(param1 == null)
         {
            return null;
         }
         var _loc4_:DelayedCall = new DelayedCall(param1,param2,rest);
         add(_loc4_);
         _loc4_.addEventListener("removedFromStage",onRemove);
         return _loc4_;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc6_:int = 0;
         var _loc4_:IAnimatable = null;
         var _loc2_:int = int(_animatables.length);
         var _loc3_:int = 0;
         var _loc5_:int = -1;
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            if(_animatables.length == 0)
            {
               return;
            }
            _loc4_ = _animatables[_loc6_];
            if(_loc4_)
            {
               if(_loc3_ != _loc6_)
               {
                  _animatables[_loc3_] = _loc4_;
                  _animatables[_loc6_] = null;
               }
               _loc4_.advanceTime(param1);
               _loc3_++;
            }
            _loc6_++;
         }
         if(_loc3_ != _loc6_)
         {
            _loc2_ = int(_animatables.length);
            while(_loc6_ < _loc2_)
            {
               _animatables[_loc3_++] = _animatables[_loc6_++];
            }
            _animatables.length = _loc3_;
         }
      }
      
      public function remove(param1:IAnimatable) : void
      {
         var _loc3_:EventDispatcher = null;
         var _loc2_:int = 0;
         if(param1)
         {
            _loc3_ = param1 as EventDispatcher;
            if(_loc3_)
            {
               _loc3_.removeEventListener("removedFromStage",onRemove);
            }
            _loc2_ = this._animatables.indexOf(param1);
            if(_loc2_ != -1)
            {
               this._animatables[_loc2_] = null;
            }
         }
      }
      
      public function destroy() : void
      {
         var _loc3_:int = 0;
         var _loc1_:IAnimatable = null;
         var _loc2_:EventDispatcher = null;
         _loc3_ = 0;
         while(_loc3_ < _animatables.length)
         {
            _loc1_ = _animatables[_loc3_];
            _loc2_ = _loc1_ as EventDispatcher;
            if(_loc2_)
            {
               _loc2_.removeEventListener("removedFromStage",onRemove);
            }
            _loc3_++;
         }
         _animatables.splice(0,_animatables.length);
      }
   }
}

