package com.wdcgame.astart.world
{
   import com.wdcgame.astart.functionUtl.ExecFunctions;
   import com.wdcgame.astart.world.aStar.IUnit;
   import flash.display.Sprite;
   
   public class Unit extends Sprite implements IUnit
   {
      
      protected var _world_x:int = -1;
      
      protected var _world_y:int = -1;
      
      protected var _isPassable:Boolean;
      
      protected var _passCost:int;
      
      protected var execFunc_worldCoordinate_change:ExecFunctions;
      
      protected var execFunc_isPassable_change:ExecFunctions;
      
      protected var execFunc_passCost_change:ExecFunctions;
      
      public function Unit()
      {
         super();
         execFunc_worldCoordinate_change = new ExecFunctions();
         execFunc_isPassable_change = new ExecFunctions();
         execFunc_passCost_change = new ExecFunctions();
      }
      
      public function addCallbackFunc_worldCoordinate_change(param1:Function, param2:Array = null) : void
      {
         execFunc_worldCoordinate_change.addFunc(param1,param2);
      }
      
      public function rmCallbackFunc_worldCoordinate_change(param1:Function) : void
      {
         execFunc_worldCoordinate_change.removeFunc(param1);
      }
      
      public function addCallbackFunc_isPassable_change(param1:Function) : void
      {
         execFunc_isPassable_change.addFunc(param1);
      }
      
      public function rmCallbackFunc_isPassable_change(param1:Function) : void
      {
         execFunc_isPassable_change.removeFunc(param1);
      }
      
      public function addCallbackFunc_passCost_change(param1:Function) : void
      {
         execFunc_passCost_change.addFunc(param1);
      }
      
      public function rmCallbackFunc_passCost_change(param1:Function) : void
      {
         execFunc_passCost_change.removeFunc(param1);
      }
      
      public function setWorldCoordinate(param1:int, param2:int) : void
      {
         if(param1 != _world_x || param2 != _world_y)
         {
            _world_x = param1;
            _world_y = param2;
            execFunc_worldCoordinate_change.exec();
         }
      }
      
      public function get world_x() : int
      {
         return _world_x;
      }
      
      public function get world_y() : int
      {
         return _world_y;
      }
      
      public function set isPassable(param1:Boolean) : void
      {
         if(param1 != _isPassable)
         {
            _isPassable = param1;
            execFunc_isPassable_change.exec();
         }
      }
      
      public function get isPassable() : Boolean
      {
         return _isPassable;
      }
      
      public function set passCost(param1:int) : void
      {
         if(param1 != _passCost)
         {
            _passCost = param1;
            execFunc_passCost_change.exec();
         }
      }
      
      public function get passCost() : int
      {
         return _passCost;
      }
   }
}

