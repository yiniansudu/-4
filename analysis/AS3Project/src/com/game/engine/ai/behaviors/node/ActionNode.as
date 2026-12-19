package com.game.engine.ai.behaviors.node
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   
   public class ActionNode extends BaseNode implements IActionNode
   {
      
      public function ActionNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         BaseNode(root).currentActionNode = this;
         BaseNode(root2).isDoAction = true;
      }
      
      public function stopBychange(param1:IActionNode) : void
      {
         if(this.root2 != ActionNode(param1).root2)
         {
            this.root2.stop();
         }
      }
   }
}

