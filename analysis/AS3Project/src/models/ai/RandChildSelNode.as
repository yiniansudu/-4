package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.ai.behaviors.node.CompositeNode;
   import com.game.engine.ai.behaviors.node.SelectorNode;
   import models.managers.BattleModelManager;
   
   public class RandChildSelNode extends SelectorNode
   {
      
      private var _rand:int = -1;
      
      public function RandChildSelNode()
      {
         super();
      }
      
      override public function get currentChild() : INode
      {
         return getChild();
      }
      
      override public function execute(param1:Object) : void
      {
         if(currentChild)
         {
            executeChild(this.input);
         }
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(param1 == true)
         {
            reSetRand();
            getRand();
         }
         else
         {
            reSetRand();
            getRand();
         }
         stop();
         returnResultToParent(true);
      }
      
      public function getRand() : void
      {
         var _loc1_:int = 0;
         if(_rand == -1)
         {
            _loc1_ = BattleModelManager.getIns().getRandom() * this.childNodes.length;
            _rand = _childIndex = _loc1_;
         }
      }
      
      public function getChild() : INode
      {
         return _childNodes[_rand];
      }
      
      public function checkAllChild() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc1_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _childNodes.length)
         {
            _loc2_ = _childNodes[_loc4_].checkCondition();
            if(_loc2_)
            {
               _loc1_.push(_loc4_);
            }
            _loc4_++;
         }
         if(_loc1_.length > 0)
         {
            _loc3_ = BattleModelManager.getIns().getRandom() * _loc1_.length;
            _rand = _loc1_[_loc3_];
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public function reSetRand() : void
      {
         _rand = -1;
      }
      
      public function getAttackRange() : Array
      {
         var _loc1_:int = 0;
         getRand();
         _loc1_ = 0;
         while(_loc1_ < CompositeNode(_childNodes[_rand]).childNodes.length)
         {
            if(CompositeNode(_childNodes[_rand]).childNodes[_loc1_] is GetInAttackRangeConNode)
            {
               return GetInAttackRangeConNode(CompositeNode(_childNodes[_rand]).childNodes[_loc1_]).getAttackRange();
            }
            _loc1_++;
         }
         return null;
      }
   }
}

