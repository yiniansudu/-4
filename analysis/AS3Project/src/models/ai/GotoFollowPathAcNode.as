package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   
   public class GotoFollowPathAcNode extends ActionNode
   {
      
      public function GotoFollowPathAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         ManEntity(param1).gotoFollowPath(data,root2);
         ManEntity(param1).addEventListener("stopFollow",onStopIdle);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopFollow",onStopIdle);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopFollow",onStopIdle);
         super.stopBychange(param1);
      }
      
      protected function onStopIdle(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
   }
}

