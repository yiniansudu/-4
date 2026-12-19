package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoJumpAcNode extends ActionNode
   {
      
      public function GotoJumpAcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         super.execute(param1);
         startAction();
         ManEntity(param1).addEventListener("stopJump",onStopJump);
      }
      
      protected function startAction() : void
      {
         ManEntity(input).gotoJumpAI(root2);
      }
      
      protected function updateManDir(param1:int) : void
      {
         var _loc2_:int = 1;
         var _loc4_:PlayerEntity = input as PlayerEntity;
         var _loc3_:PlayerEntity = _loc4_.userVo.getHatredEntity();
         if(_loc3_)
         {
            if(_loc3_.position.x < input.position.x)
            {
               _loc2_ = -1;
            }
            ManEntity(input).updateDirection(_loc2_);
         }
      }
      
      protected function onStopJump(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopJump",onStopJump);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopJump",onStopJump);
         super.stopBychange(param1);
      }
   }
}

