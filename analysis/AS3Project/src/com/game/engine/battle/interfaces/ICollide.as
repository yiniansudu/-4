package com.game.engine.battle.interfaces
{
   import flash.display.Bitmap;
   
   public interface ICollide
   {
      
      function startCollide() : void;
      
      function endCollide() : void;
      
      function getCollidedWidth(param1:ICollide) : Boolean;
      
      function collided(param1:ICollide, param2:ICollide) : void;
      
      function canCollide() : Boolean;
      
      function isDeleteCollide() : Boolean;
      
      function getHitBox() : Bitmap;
      
      function canAttCollide() : Boolean;
   }
}

