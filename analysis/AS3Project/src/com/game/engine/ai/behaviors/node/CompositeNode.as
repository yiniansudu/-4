package com.game.engine.ai.behaviors.node
{
   import com.game.engine.ai.behaviors.interfaceclass.ICompositeNode;
   import com.game.engine.ai.behaviors.interfaceclass.IConditionNode;
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import viewers.entitys.man.PlayerEntity;
   
   public class CompositeNode extends BaseNode implements ICompositeNode
   {
      
      protected var _childNodes:Vector.<INode> = new Vector.<INode>();
      
      protected var _childIndex:Number;
      
      protected var _conditions:Vector.<INode>;
      
      private var _checkFirstCon:Boolean = true;
      
      protected var _conditionResult:Boolean;
      
      public function CompositeNode()
      {
         super();
         _conditions = new Vector.<INode>();
      }
      
      public function get conditionResult() : Boolean
      {
         return _conditionResult;
      }
      
      public function get childNodes() : Vector.<INode>
      {
         return _childNodes;
      }
      
      public function addNode(param1:INode) : void
      {
         _childNodes.push(param1);
         param1.parent = this;
         if(param1 is IConditionNode && _checkFirstCon)
         {
            _conditions.push(param1);
         }
         else
         {
            _checkFirstCon = false;
         }
      }
      
      public function removeNode(param1:INode) : void
      {
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         if(PlayerEntity(input).isHurting || PlayerEntity(input).isReadyCanAI == false || PlayerEntity(input).buff_yuan_xian)
         {
            _loc1_ = false;
            this._conditionResult = _loc1_;
            return _loc1_;
         }
         _loc2_ = 0;
         while(_loc2_ < _conditions.length)
         {
            if(_conditions[_loc2_].checkCondition() == false)
            {
               _loc1_ = false;
               break;
            }
            _loc2_++;
         }
         this._conditionResult = _loc1_;
         return _loc1_;
      }
      
      override public function execute(param1:Object) : void
      {
         _childIndex = 0;
         super.execute(param1);
         if(this.childNodes.length > 0)
         {
            executeChild(param1);
         }
         else
         {
            returnResultToParent(false);
         }
      }
      
      protected function executeChild(param1:Object) : void
      {
         currentChild.execute(param1);
      }
      
      public function childSetResult(param1:Boolean, param2:INode) : void
      {
      }
      
      public function get currentChild() : INode
      {
         if(_childIndex >= _childNodes.length)
         {
            return null;
         }
         return _childNodes[_childIndex];
      }
      
      public function getChildIndex(param1:INode) : int
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < _childNodes.length)
         {
            if(_childNodes[_loc2_] == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return _childNodes.indexOf(param1);
      }
      
      override public function enter() : void
      {
         super.enter();
         reset();
      }
      
      public function reset() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _childNodes.length)
         {
            _childNodes[_loc1_].enter();
            _loc1_++;
         }
      }
   }
}

