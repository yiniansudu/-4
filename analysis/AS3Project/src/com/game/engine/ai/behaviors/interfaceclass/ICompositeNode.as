package com.game.engine.ai.behaviors.interfaceclass
{
   public interface ICompositeNode
   {
      
      function addNode(param1:INode) : void;
      
      function removeNode(param1:INode) : void;
      
      function reset() : void;
      
      function childSetResult(param1:Boolean, param2:INode) : void;
   }
}

