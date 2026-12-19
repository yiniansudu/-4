package com.wdcgame.astart.world.aStar
{
   import com.wdcgame.astart.functionUtl.ExecFunctions;
   import com.wdcgame.astart.world.aStar.BHeaps.BPNode;
   
   public final class Node
   {
      
      internal var _world_x:uint;
      
      internal var _world_y:uint;
      
      internal var parent:Node;
      
      public var bstNode:BPNode;
      
      internal var links:Vector.<Link>;
      
      internal var searchPathCheckNum:uint;
      
      internal var walkableRangeCheckNum:uint;
      
      internal var _walkable:Boolean;
      
      internal var costMultiplier:int;
      
      public var f:int;
      
      internal var g:int;
      
      private var _units:Vector.<IUnit>;
      
      private var execFunc_passCost_change:ExecFunctions;
      
      public function Node(param1:uint, param2:uint)
      {
         super();
         _world_x = param1;
         _world_y = param2;
         _walkable = true;
         _units = new Vector.<IUnit>();
         execFunc_passCost_change = new ExecFunctions();
      }
      
      public function addCallbackFunc_passCost_change(param1:Function, param2:Array = null) : void
      {
         execFunc_passCost_change.addFunc(param1,param2);
      }
      
      public function rmCallbackFunc_passCost_change(param1:Function) : void
      {
         execFunc_passCost_change.removeFunc(param1);
      }
      
      private function refreshPassCost() : void
      {
         var _loc2_:int = costMultiplier;
         costMultiplier = 0;
         for each(var _loc1_:IUnit in _units)
         {
            if(!_loc1_.isPassable)
            {
               if(_walkable)
               {
                  _walkable = false;
                  execFunc_passCost_change.exec();
               }
               return;
            }
            costMultiplier += _loc1_.passCost;
         }
         if(costMultiplier != _loc2_)
         {
            execFunc_passCost_change.exec();
         }
      }
      
      private function unit_isPassable_change(param1:IUnit) : void
      {
         refreshPassCost();
      }
      
      private function unit_passCost_change(param1:IUnit) : void
      {
         refreshPassCost();
      }
      
      public function addUnit(param1:IUnit) : Boolean
      {
         if(_walkable)
         {
            if(_units.indexOf(param1) == -1)
            {
               param1.addCallbackFunc_isPassable_change(unit_isPassable_change);
               param1.addCallbackFunc_passCost_change(unit_passCost_change);
               _units[_units.length] = param1;
               refreshPassCost();
               return true;
            }
         }
         return false;
      }
      
      public function rmUnit(param1:IUnit) : Boolean
      {
         var _loc2_:int = _units.indexOf(param1);
         if(_loc2_ != -1)
         {
            param1.rmCallbackFunc_isPassable_change(unit_isPassable_change);
            param1.rmCallbackFunc_passCost_change(unit_passCost_change);
            _units.splice(_loc2_,1);
            refreshPassCost();
            return true;
         }
         return false;
      }
      
      public function getUnit(param1:uint) : IUnit
      {
         if(param1 < _units.length)
         {
            return _units[param1];
         }
         return null;
      }
      
      public function getUnitIndex(param1:IUnit) : uint
      {
         return _units.indexOf(param1);
      }
      
      public function get world_x() : uint
      {
         return _world_x;
      }
      
      public function get world_y() : uint
      {
         return _world_y;
      }
      
      public function get walkable() : Boolean
      {
         return _walkable;
      }
      
      public function get unitNum() : uint
      {
         return _units.length;
      }
   }
}

