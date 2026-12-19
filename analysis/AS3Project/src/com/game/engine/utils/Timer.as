package com.game.engine.utils
{
   import com.game.engine.animation.DelayedCall;
   import com.game.engine.core.GameFrame;
   
   public class Timer extends DelayedCall
   {
      
      private var _params:Array;
      
      private var _current:Number;
      
      private var _call:Function;
      
      private var _delay:Number;
      
      public var name:String;
      
      public function Timer(param1:Function, param2:Number, param3:int = 1, ... rest)
      {
         super(param1,param2,rest);
         _delay = param2;
         _call = param1;
         this._params = rest;
         this.repeatCount = param3;
      }
      
      public function start() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.add(this);
         }
      }
      
      public function destroy() : void
      {
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
      
      public function pause() : void
      {
         GameFrame.juggler.remove(this);
      }
      
      public function resume() : void
      {
         GameFrame.juggler.add(this);
      }
   }
}

