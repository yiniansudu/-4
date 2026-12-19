package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   
   public class GotoWaitAcNode extends ActionNode
   {
      
      public function GotoWaitAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         ManEntity(param1).gotoWait(data,root2);
         ManEntity(param1).addEventListener("stopIdle",onStopIdle);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopIdle",onStopIdle);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopIdle",onStopIdle);
         super.stopBychange(param1);
      }
      
      protected function onStopIdle(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
   }
}

