package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoPatrolAcNode extends ActionNode
   {
      
      public function GotoPatrolAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         if(PlayerEntity(param1).isReadyCanAI == false)
         {
            this.stop();
            this.returnResultToParent(false);
            return;
         }
         super.execute(param1);
         ManEntity(param1).gotoPatrol();
         ManEntity(param1).addEventListener("stopWalk",onStopWalk);
      }
      
      protected function onStopWalk(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopWalk",onStopWalk);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopWalk",onStopWalk);
         super.stopBychange(param1);
      }
   }
}

