package com.game.engine.ai.behaviors.node
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.ai.behaviors.interfaceclass.ISequenceNode;
   
   public class SequenceNode extends CompositeNode implements ISequenceNode
   {
      
      public function SequenceNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(param1 == false)
         {
            this.stop();
            returnResultToParent(false);
         }
         else
         {
            _childIndex = getChildIndex(param2) + 1;
            if(currentChild)
            {
               executeChild(this.input);
            }
            else
            {
               stop();
               returnResultToParent(true);
            }
         }
      }
   }
}

