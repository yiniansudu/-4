package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   
   public class GotoFollowAcNode extends ActionNode
   {
      
      public function GotoFollowAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         ManEntity(param1).gotoFollow();
         ManEntity(param1).addEventListener("stopFollow",onStopWalk);
      }
      
      protected function onStopWalk(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopFollow",onStopWalk);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopFollow",onStopWalk);
         super.stopBychange(param1);
      }
   }
}

