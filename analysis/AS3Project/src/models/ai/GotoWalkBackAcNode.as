package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoWalkBackAcNode extends ActionNode
   {
      
      public function GotoWalkBackAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         ManEntity(param1).gotoWalkBack(param1 as PlayerEntity,data,root2);
         ManEntity(param1).addEventListener("stopWalkBack",onStopIdle);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopWalkBack",onStopIdle);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopWalkBack",onStopIdle);
         super.stopBychange(param1);
      }
      
      protected function onStopIdle(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
   }
}

