package com.wdcgame.astart.world.aStar
{
   import com.wdcgame.astart.world.aStar.BHeaps.BHeapForMin;
   import flash.display.Sprite;
   import flash.utils.getTimer;
   
   public final class AStar
   {
      
      public static const STRAIGHT_COST:int = 100;
      
      public static const DIAG_COST:int = 140;
      
      public static const STRAIGHT_COST_DIVIDE10:int = 10;
      
      public static const DIAG_COST_DIVIDE10:int = 14;
      
      private var _nodes:Vector.<Vector.<Node>>;
      
      private var _numCols:int;
      
      private var _numRows:int;
      
      private var _heuristic:Function;
      
      private var searchPathCheckNum:int;
      
      private var walkableRangeCheckNum:int;
      
      private var _isFourWay:Boolean;
      
      private var minBinaryHeapForOpenList:BHeapForMin;
      
      private var _gridArr:Array;
      
      public function AStar(param1:int, param2:int, param3:Boolean = false)
      {
         super();
         _numCols = param1;
         _numRows = param2;
         _isFourWay = param3;
         _heuristic = manhattan;
         build();
      }
      
      public static function manhattan(param1:int, param2:int, param3:int, param4:int) : int
      {
         return ((param1 > param3 ? param1 - param3 : param3 - param1) + (param2 > param4 ? param2 - param4 : param4 - param2)) * 100;
      }
      
      public static function diagonal(param1:int, param2:int, param3:int, param4:int) : int
      {
         var _loc5_:int = param1 > param3 ? param1 - param3 : param3 - param1;
         var _loc6_:int = param2 > param4 ? param2 - param4 : param4 - param2;
         return _loc5_ > _loc6_ ? 140 * _loc6_ + 100 * (_loc5_ - _loc6_) : 140 * _loc5_ + 100 * (_loc6_ - _loc5_);
      }
      
      public function getNode(param1:int, param2:int) : Node
      {
         if(-1 < param1 && param1 < _numCols && (-1 < param2 && param2 < _numRows))
         {
            return _nodes[param1][param2];
         }
         return null;
      }
      
      private function getAdjacentNodes(param1:Node) : Vector.<Node>
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:Node = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Vector.<Node> = new Vector.<Node>();
         _loc2_ = Math.max(0,param1._world_x - 1);
         _loc4_ = Math.min(_numCols - 1,param1._world_x + 1);
         _loc3_ = Math.max(0,param1._world_y - 1);
         _loc5_ = Math.min(_numRows - 1,param1._world_y + 1);
         _loc9_ = _loc2_;
         while(_loc9_ <= _loc4_)
         {
            _loc7_ = _loc3_;
            for(; _loc7_ <= _loc5_; _loc7_++)
            {
               _loc6_ = _nodes[_loc9_][_loc7_];
               if(_loc6_ != param1)
               {
                  if(_isFourWay)
                  {
                     if(!(_loc9_ == param1._world_x || _loc7_ == param1._world_y))
                     {
                        continue;
                     }
                  }
                  _loc8_[_loc8_.length] = _loc6_;
               }
            }
            _loc9_++;
         }
         return _loc8_;
      }
      
      private function refreshNodeLinks(param1:Node) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Vector.<Node> = getAdjacentNodes(param1);
         var _loc2_:Vector.<Link> = new Vector.<Link>();
         for each(var _loc3_:Node in _loc5_)
         {
            if(_loc3_.walkable)
            {
               if(param1._world_x != _loc3_._world_x && param1._world_y != _loc3_._world_y)
               {
                  if(!_nodes[param1._world_x][_loc3_._world_y].walkable || !_nodes[_loc3_._world_x][param1._world_y].walkable)
                  {
                     continue;
                  }
                  _loc4_ = 140 + _loc3_.costMultiplier * 14;
               }
               else
               {
                  _loc4_ = 100 + _loc3_.costMultiplier * 10;
               }
               _loc2_[_loc2_.length] = new Link(_loc3_,_loc4_);
            }
         }
         _loc2_.fixed = true;
         param1.links = _loc2_;
      }
      
      private function refreshLinksOfAdjacentNodes(param1:Node) : void
      {
         var _loc2_:Vector.<Node> = getAdjacentNodes(param1);
         for each(var _loc3_:Node in _loc2_)
         {
            refreshNodeLinks(_loc3_);
         }
      }
      
      private function refreshLinksOfAllNodes() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _numCols)
         {
            _loc1_ = 0;
            while(_loc1_ < _numRows)
            {
               refreshNodeLinks(_nodes[_loc2_][_loc1_]);
               _loc1_++;
            }
            _loc2_++;
         }
      }
      
      private function searchBaseBinaryHeap(param1:Node, param2:Node, param3:uint) : Boolean
      {
         var _loc10_:Node = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:Vector.<Link> = undefined;
         var _loc8_:uint = param3 + 1;
         minBinaryHeapForOpenList.reset();
         var _loc7_:BHeapForMin = minBinaryHeapForOpenList;
         param1.g = 0;
         param1.f = param1.g + _heuristic(param1._world_x,param1._world_y,param2._world_x,param2._world_y);
         param1.searchPathCheckNum = _loc8_;
         var _loc6_:Node = param1;
         while(_loc6_ != param2)
         {
            _loc11_ = _loc6_.links;
            for each(var _loc9_:Link in _loc11_)
            {
               _loc10_ = _loc9_.node;
               _loc5_ = _loc6_.g + _loc9_.cost;
               if(_loc10_.searchPathCheckNum >= param3)
               {
                  if(_loc10_.g > _loc5_)
                  {
                     _loc10_.f = _loc5_ + _heuristic(_loc10_._world_x,_loc10_._world_y,param2._world_x,param2._world_y);
                     _loc10_.g = _loc5_;
                     _loc10_.parent = _loc6_;
                     if(_loc10_.searchPathCheckNum == param3)
                     {
                        _loc7_.modify(_loc10_.bstNode);
                     }
                  }
               }
               else
               {
                  _loc10_.f = _loc5_ + _heuristic(_loc10_._world_x,_loc10_._world_y,param2._world_x,param2._world_y);
                  _loc10_.g = _loc5_;
                  _loc10_.parent = _loc6_;
                  _loc10_.bstNode = _loc7_.push(_loc10_);
                  _loc10_.searchPathCheckNum = param3;
               }
            }
            if(!_loc7_.head)
            {
               return false;
            }
            _loc6_ = _loc7_.pop();
            _loc6_.searchPathCheckNum = _loc8_;
         }
         return true;
      }
      
      public function findPath(param1:Node, param2:Node) : Vector.<Node>
      {
         var _loc4_:Node = null;
         var _loc6_:Vector.<Node> = undefined;
         var _loc5_:uint = 0;
         var _loc3_:Number = getTimer();
         searchPathCheckNum += 2;
         if(searchBaseBinaryHeap(param1,param2,searchPathCheckNum))
         {
            _loc4_ = param2;
            _loc6_ = Vector.<Node>([_loc4_]);
            _loc5_ = 0;
            while(_loc4_ != param1)
            {
               _loc4_ = _loc4_.parent;
               _loc6_[++_loc5_] = _loc4_;
            }
            return _loc6_;
         }
         return null;
      }
      
      public function walkableRange(param1:Node, param2:int) : Vector.<Node>
      {
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc15_:Node = null;
         var _loc14_:Vector.<Node> = undefined;
         walkableRangeCheckNum = walkableRangeCheckNum + 1;
         var _loc3_:int = param2 / 100;
         var _loc9_:int = int(_nodes.length);
         var _loc7_:int = int(_nodes[0].length);
         var _loc12_:int = Math.max(param1._world_x - _loc3_,0);
         var _loc4_:int = Math.min(param1._world_x + _loc3_,_loc9_ - 1);
         var _loc13_:int = Math.max(param1._world_y - _loc3_,0);
         var _loc6_:int = Math.min(param1._world_y + _loc3_,_loc7_ - 1);
         var _loc5_:Vector.<Node> = new Vector.<Node>();
         _loc10_ = _loc12_;
         while(_loc10_ <= _loc4_)
         {
            _loc8_ = _loc13_;
            while(_loc8_ <= _loc6_)
            {
               _loc15_ = _nodes[_loc10_][_loc8_];
               if(_loc15_.walkable)
               {
                  if(_loc15_.walkableRangeCheckNum != walkableRangeCheckNum)
                  {
                     _loc14_ = findPath(param1,_loc15_);
                     if(_loc14_ && _loc14_[_loc14_.length - 1].f <= param2)
                     {
                        for each(var _loc11_:Node in _loc14_)
                        {
                           if(_loc11_.walkableRangeCheckNum != walkableRangeCheckNum)
                           {
                              _loc11_.walkableRangeCheckNum = walkableRangeCheckNum;
                              _loc5_[_loc5_.length] = _loc11_;
                           }
                        }
                     }
                  }
               }
               _loc8_++;
            }
            _loc10_++;
         }
         return _loc5_;
      }
      
      public function buildArr(param1:Array, param2:Sprite) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:AbstractUnit = null;
         var _loc3_:Node = null;
         _loc7_ = 0;
         while(_loc7_ < _numCols)
         {
            _loc6_ = 0;
            while(_loc6_ < _numRows)
            {
               _loc5_ = int(param1[_loc6_][_loc7_]);
               _loc4_ = new AbstractUnit();
               if(_loc5_ == 1)
               {
                  _loc4_.isPassable = false;
               }
               else
               {
                  _loc4_.isPassable = true;
                  _loc4_.passCost = 2;
               }
               _loc3_ = _nodes[_loc7_][_loc6_];
               _loc3_.addUnit(_loc4_);
               param2.addChild(_loc4_);
               _loc4_.x = _loc3_.world_x * 32;
               _loc4_.y = _loc3_.world_y * 32;
               if(_loc5_ == 1)
               {
               }
               _loc6_++;
            }
            _loc7_++;
         }
      }
      
      private function build() : void
      {
         var _loc1_:Node = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _nodes = new Vector.<Vector.<Node>>(_numCols,true);
         _loc3_ = 0;
         while(_loc3_ < _numCols)
         {
            _nodes[_loc3_] = new Vector.<Node>(_numRows,true);
            _loc2_ = 0;
            while(_loc2_ < _numRows)
            {
               _loc1_ = new Node(_loc3_,_loc2_);
               _loc1_.addCallbackFunc_passCost_change(refreshLinksOfAdjacentNodes,[_loc1_]);
               _nodes[_loc3_][_loc2_] = _loc1_;
               _loc2_++;
            }
            _loc3_++;
         }
         if(_nodes.length > 0)
         {
            refreshLinksOfAllNodes();
            minBinaryHeapForOpenList = new BHeapForMin(numCols * numRows / 2);
         }
      }
      
      public function get numCols() : int
      {
         return _numCols;
      }
      
      public function get numRows() : int
      {
         return _numRows;
      }
      
      public function set isFourWay(param1:Boolean) : void
      {
         if(param1 != _isFourWay)
         {
            _isFourWay = param1;
            refreshLinksOfAllNodes();
         }
      }
      
      public function get isFourWay() : Boolean
      {
         return _isFourWay;
      }
      
      public function set heuristic(param1:Function) : void
      {
         if(param1 != _heuristic)
         {
            _heuristic = param1;
         }
      }
      
      public function get heuristic() : Function
      {
         return _heuristic;
      }
   }
}

