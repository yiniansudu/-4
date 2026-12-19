package com.wdcgame.astart.world.aStar.BHeaps
{
   import com.wdcgame.astart.world.aStar.Node;
   public class BHeapForMin
   {
      
      private var nodes:Vector.<BPNode>;
      
      private var _len:int;
      
      public var head:BPNode;
      
      private var $nodePool:Vector.<BPNode> = new Vector.<BPNode>();
      
      public function BHeapForMin(param1:int)
      {
         var _loc2_:int = 0;
         super();
         nodes = new Vector.<BPNode>(param1,true);
         _loc2_ = 0;
         while(_loc2_ < param1)
         {
            $nodePool[_loc2_] = new BPNode(null,null);
            _loc2_++;
         }
      }
      
      private function getNode(param1:*, param2:BPNode) : BPNode
      {
         var _loc3_:BPNode = null;
         var _loc4_:* = null;
         if($nodePool.length)
         {
            _loc3_ = $nodePool.pop();
            _loc3_.data = param1;
            _loc3_.parent = param2;
            return _loc3_;
         }
         return new BPNode(param1,param2);
      }
      
      private function storeNode(param1:BPNode) : void
      {
         param1.parent = param1.leftChild = param1.rightChild = null;
         param1.data = null;
         $nodePool.push(param1);
      }
      
      private function modifyToLeaf(param1:BPNode) : BPNode
      {
         var _loc4_:BPNode = null;
         var _loc3_:BPNode = null;
         var _loc2_:Node = param1.data;
         var _loc5_:int = _loc2_.f;
         while(true)
         {
            _loc4_ = param1.leftChild;
            _loc3_ = param1.rightChild;
            if(_loc3_ && _loc3_.data.f < _loc4_.data.f)
            {
               if(_loc5_ <= _loc3_.data.f)
               {
                  break;
               }
               param1.data = _loc3_.data;
               param1.data.bstNode = param1;
               param1 = _loc3_;
            }
            else
            {
               if(!(_loc4_ && _loc4_.data.f < _loc5_))
               {
                  break;
               }
               param1.data = _loc4_.data;
               param1.data.bstNode = param1;
               param1 = _loc4_;
            }
         }
         param1.data = _loc2_;
         param1.data.bstNode = param1;
         return param1;
      }
      
      private function modifyToRoot(param1:BPNode) : BPNode
      {
         var _loc2_:Node = param1.data;
         var _loc4_:int = _loc2_.f;
         var _loc3_:BPNode = param1.parent;
         while(_loc3_)
         {
            if(_loc4_ >= _loc3_.data.f)
            {
               break;
            }
            param1.data = _loc3_.data;
            param1.data.bstNode = param1;
            param1 = param1.parent;
            _loc3_ = param1.parent;
         }
         param1.data = _loc2_;
         param1.data.bstNode = param1;
         return param1;
      }
      
      public function modify(param1:BPNode) : BPNode
      {
         if(param1.parent && param1.parent.data.f > param1.data.f)
         {
            return modifyToRoot(param1);
         }
         return modifyToLeaf(param1);
      }
      
      public function push(param1:*) : BPNode
      {
         var _loc2_:BPNode = null;
         var _loc3_:BPNode = null;
         if(head)
         {
            _loc2_ = nodes[_len >> 1];
            _loc3_ = getNode(param1,_loc2_);
            _loc3_.data.bstNode = _loc3_;
            if(!_loc2_.leftChild)
            {
               _loc2_.leftChild = _loc3_;
            }
            else
            {
               _loc2_.rightChild = _loc3_;
            }
            nodes[_len] = _loc3_;
            _len = _len + 1;
            return modifyToRoot(_loc3_);
         }
         nodes[1] = head = getNode(param1,null);
         head.data.bstNode = head;
         _len = 2;
         return head;
      }
      
      public function pop() : *
      {
         var _loc2_:BPNode = null;
         var _loc1_:Node = head.data;
         var _loc3_:BPNode = nodes[--_len];
         if(_loc3_ != head)
         {
            _loc2_ = _loc3_.parent;
            if(_loc2_.leftChild == _loc3_)
            {
               _loc2_.leftChild = null;
            }
            else
            {
               _loc2_.rightChild = null;
            }
            head.data = _loc3_.data;
            head.data.bstNode = head;
            modifyToLeaf(head);
         }
         else
         {
            head = null;
         }
         storeNode(nodes[_len]);
         nodes[_len] = null;
         return _loc1_;
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ < _len)
         {
            storeNode(nodes[_loc1_]);
            nodes[_loc1_] = null;
            _loc1_++;
         }
         _len = 1;
         head = null;
      }
      
      public function get array() : Vector.<BPNode>
      {
         return nodes;
      }
   }
}

