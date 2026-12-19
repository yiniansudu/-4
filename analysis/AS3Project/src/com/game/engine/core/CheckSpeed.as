package com.game.engine.core
{
   import flash.display.Stage;
   import flash.events.Event;
   import flash.utils.getTimer;
   
   public class CheckSpeed
   {
      
      private var stage:Stage;
      
      private var _lastTime:int;
      
      private var _lastDateTime:Number;
      
      private var _callHasSpeedFunc:Function;
      
      private var _total:int = 0;
      
      public function CheckSpeed(param1:Stage, param2:Function = null)
      {
         super();
         this.stage = param1;
         this._callHasSpeedFunc = param2;
         start();
      }
      
      public function start() : void
      {
         stage.addEventListener("enterFrame",onEnterFrame);
         _lastTime = getTimer();
         var _loc1_:Date = new Date();
         _lastDateTime = _loc1_.time;
      }
      
      public function stop() : void
      {
         stage.removeEventListener("enterFrame",onEnterFrame);
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         var _loc3_:Number = getTimer();
         var _loc5_:Date = new Date();
         var _loc4_:Number = _loc3_ - _lastTime;
         var _loc2_:Number = _loc5_.time - _lastDateTime;
         if(_loc4_ - _loc2_ > 10)
         {
            _total = _total + 1;
            if(_total >= 10)
            {
               _callHasSpeedFunc.call(null);
               stop();
            }
         }
         else
         {
            _total = 0;
         }
         _lastTime = _loc3_;
         _lastDateTime = _loc5_.time;
      }
      
      public function destroy() : void
      {
         stop();
      }
   }
}

