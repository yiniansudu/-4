package com.wdcgame.astart.world.aStar
{
   public interface IUnit
   {
      
      function addCallbackFunc_worldCoordinate_change(param1:Function, param2:Array = null) : void;
      
      function rmCallbackFunc_worldCoordinate_change(param1:Function) : void;
      
      function addCallbackFunc_isPassable_change(param1:Function) : void;
      
      function rmCallbackFunc_isPassable_change(param1:Function) : void;
      
      function addCallbackFunc_passCost_change(param1:Function) : void;
      
      function rmCallbackFunc_passCost_change(param1:Function) : void;
      
      function setWorldCoordinate(param1:int, param2:int) : void;
      
      function get world_x() : int;
      
      function get world_y() : int;
      
      function set isPassable(param1:Boolean) : void;
      
      function get isPassable() : Boolean;
      
      function set passCost(param1:int) : void;
      
      function get passCost() : int;
   }
}

