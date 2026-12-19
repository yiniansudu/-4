package com.wdcgame.astart.world.aStar.BHeaps
{
   import com.wdcgame.astart.world.aStar.Node;
   
   public class BPNode
   {
      
      internal var parent:BPNode;
      
      internal var leftChild:BPNode;
      
      internal var rightChild:BPNode;
      
      internal var data:Node;
      
      public function BPNode(param1:*, param2:BPNode)
      {
         super();
         this.data = param1;
         this.parent = param2;
      }
   }
}

