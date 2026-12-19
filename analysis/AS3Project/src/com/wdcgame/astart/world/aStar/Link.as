package com.wdcgame.astart.world.aStar
{
   public class Link
   {
      
      public var node:Node;
      
      public var cost:int;
      
      public function Link(param1:Node, param2:int)
      {
         super();
         this.node = param1;
         this.cost = param2;
      }
   }
}

