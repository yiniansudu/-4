package com.game.engine.ai.behaviors.node
{
   import com.game.engine.ai.behaviors.interfaceclass.ICompositeNode;
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import models.vo.BehaviorConfigVO;
   
   public class BaseNode implements INode
   {
      
      protected var _parent:ICompositeNode;
      
      protected var _running:Boolean;
      
      protected var _nodeName:String;
      
      protected var _input:Object;
      
      protected var _isComplete:Boolean;
      
      private var _currentActionNode:ActionNode;
      
      private var _root:INode;
      
      private var _data:BehaviorConfigVO;
      
      private var _isDoAction:Boolean;
      
      public function BaseNode()
      {
         super();
      }
      
      public function get data() : BehaviorConfigVO
      {
         return _data;
      }
      
      public function set data(param1:BehaviorConfigVO) : void
      {
         _data = param1;
      }
      
      public function set input(param1:Object) : void
      {
         _input = param1;
      }
      
      public function get isDoAction() : Boolean
      {
         return _isDoAction;
      }
      
      public function set isDoAction(param1:Boolean) : void
      {
         _isDoAction = param1;
      }
      
      public function get isComplete() : Boolean
      {
         return _isComplete;
      }
      
      public function get running() : Boolean
      {
         return _running;
      }
      
      public function get input() : Object
      {
         return _input;
      }
      
      public function enter() : void
      {
         _running = false;
         _isComplete = false;
      }
      
      public function execute(param1:Object) : void
      {
         if(!_input)
         {
            this._input = param1;
         }
         _running = true;
         _isComplete = false;
      }
      
      public function stop() : void
      {
         _isComplete = true;
         _isDoAction = false;
      }
      
      public function exit() : void
      {
         _running = false;
         _isComplete = true;
      }
      
      public function returnResultToParent(param1:Boolean) : void
      {
         if(_parent)
         {
            _parent.childSetResult(param1,this);
         }
      }
      
      public function set nodeName(param1:String) : void
      {
         _nodeName = param1;
      }
      
      public function get nodeName() : String
      {
         return _nodeName;
      }
      
      public function set parent(param1:ICompositeNode) : void
      {
         _parent = param1;
      }
      
      public function get parent() : ICompositeNode
      {
         return _parent;
      }
      
      public function get currentActionNode() : ActionNode
      {
         return _currentActionNode;
      }
      
      public function set currentActionNode(param1:ActionNode) : void
      {
         if(param1 == _currentActionNode)
         {
            return;
         }
         if(_currentActionNode)
         {
            _currentActionNode.stopBychange(param1);
         }
         _currentActionNode = param1;
      }
      
      public function toString() : String
      {
         return this.nodeName;
      }
      
      public function set root(param1:INode) : void
      {
         _root = param1;
      }
      
      public function get root() : INode
      {
         return _root;
      }
      
      public function get root2() : INode
      {
         var _loc1_:BaseNode = this.parent as BaseNode;
         while(_loc1_)
         {
            if(_loc1_.parent == root)
            {
               return _loc1_;
            }
            _loc1_ = _loc1_.parent as BaseNode;
         }
         return null;
      }
      
      public function setRunning(param1:Boolean) : void
      {
         this._running = true;
      }
      
      public function checkCondition() : Boolean
      {
         return true;
      }
      
      public function set next(param1:INode) : void
      {
      }
      
      public function get next() : INode
      {
         return null;
      }
   }
}

