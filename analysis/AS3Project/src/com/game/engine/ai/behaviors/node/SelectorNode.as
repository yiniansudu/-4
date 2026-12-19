package com.game.engine.ai.behaviors.node
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.ai.behaviors.interfaceclass.ISelectorNode;
   
   public class SelectorNode extends CompositeNode implements ISelectorNode
   {
      
      public function SelectorNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         if(isComplete)
         {
            trace(this,"this.complete==true");
            if(this == this.root)
            {
               enter();
            }
            trace(this,"this.runing=" + this.running);
            return;
         }
         super.execute(param1);
      }
      
      override public function childSetResult(param1:Boolean, param2:INode) : void
      {
         if(param1 == true)
         {
            stop();
            returnResultToParent(true);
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
               trace("selOver=",this,"this.complete",this.isComplete);
               returnResultToParent(true);
            }
         }
      }
   }
}

