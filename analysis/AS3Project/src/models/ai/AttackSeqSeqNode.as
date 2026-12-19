package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.ai.behaviors.node.SequenceNode;
   
   public class AttackSeqSeqNode extends SequenceNode
   {
      
      private var _randChild:RandChildSelNode;
      
      public function AttackSeqSeqNode()
      {
         super();
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         super.childSetResult(param1,param2);
      }
      
      override public function addNode(param1:INode) : void
      {
         super.addNode(param1);
         if(param1 is RandChildSelNode)
         {
            this._randChild = param1 as RandChildSelNode;
            this._randChild.getRand();
         }
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:Boolean = true;
         if(this._randChild == null)
         {
            return super.checkCondition();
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
         if(_loc1_)
         {
            _loc1_ = this._randChild.checkAllChild();
         }
         this._conditionResult = _loc1_;
         return _loc1_;
      }
      
      public function getFirstAttackRange() : Array
      {
         var _loc1_:int = 0;
         if(this._randChild == null)
         {
            _loc1_ = 0;
            while(_loc1_ < _childNodes.length)
            {
               if(_childNodes[_loc1_] is GetInAttackRangeConNode)
               {
                  return GetInAttackRangeConNode(_childNodes[_loc1_]).getAttackRange();
               }
               _loc1_++;
            }
            return null;
         }
         return this._randChild.getAttackRange();
      }
   }
}

