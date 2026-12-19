package com.game.engine.ai.behaviors.interfaceclass
{
   public interface INode
   {
      
      function enter() : void;
      
      function execute(param1:Object) : void;
      
      function stop() : void;
      
      function exit() : void;
      
      function set next(param1:INode) : void;
      
      function get next() : INode;
      
      function set parent(param1:ICompositeNode) : void;
      
      function get parent() : ICompositeNode;
      
      function set root(param1:INode) : void;
      
      function get root() : INode;
      
      function set nodeName(param1:String) : void;
      
      function get nodeName() : String;
      
      function get isComplete() : Boolean;
      
      function returnResultToParent(param1:Boolean) : void;
      
      function checkCondition() : Boolean;
   }
}

