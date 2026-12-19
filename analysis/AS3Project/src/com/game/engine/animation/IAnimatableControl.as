package com.game.engine.animation
{
   public interface IAnimatableControl
   {
      
      function play() : void;
      
      function stop() : void;
      
      function pause() : void;
      
      function gotoAndStop(param1:int) : void;
      
      function gotoAndPlay(param1:int) : void;
   }
}

