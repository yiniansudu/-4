package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import flash.events.Event;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoAwayAcNode extends ActionNode
   {
      
      public function GotoAwayAcNode()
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
         var _loc3_:PlayerEntity = param1 as PlayerEntity;
         var _loc2_:PlayerEntity = _loc3_.userVo.getHatredEntity();
         if(_loc2_)
         {
            ManEntity(param1).gotoAway(_loc2_,data.value,root2);
            ManEntity(param1).addEventListener("stopAway",onStopAway);
         }
         else
         {
            onStopAway(null);
         }
      }
      
      protected function onStopAway(param1:Event) : void
      {
         this.stop();
         this.returnResultToParent(true);
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopAway",onStopAway);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopAway",onStopAway);
         super.stopBychange(param1);
      }
   }
}

