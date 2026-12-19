package models.ai
{
   import com.game.engine.ai.behaviors.interfaceclass.IActionNode;
   import com.game.engine.ai.behaviors.node.ActionNode;
   import com.game.utils.Vector2D;
   import flash.events.Event;
   import models.GameEvent;
   import viewers.entitys.boats.BoatEntity;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class GotoAttack1AcNode extends ActionNode
   {
      
      protected var _ac:uint = 41;
      
      public function GotoAttack1AcNode()
      {
         super();
      }
      
      override public function execute(param1:Object) : void
      {
         var _loc2_:Boolean = true;
         if(_ac == 41 || _ac == 42 || _ac == 43 || _ac == 44 || _ac == 45)
         {
         }
         if(PlayerEntity(param1).getCanNotAttack())
         {
            _loc2_ = false;
         }
         if(PlayerEntity(param1).isReadyCanAI == false || _loc2_ == false)
         {
            this.stop();
            this.returnResultToParent(false);
            return;
         }
         super.execute(param1);
         updateManDir(_ac);
         ManEntity(param1).addEventListener("stopAttack",onStopAttack);
         startAction(_ac);
      }
      
      protected function updateManDir(param1:int) : void
      {
         var _loc4_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc3_:int = 1;
         var _loc6_:PlayerEntity = input as PlayerEntity;
         var _loc5_:PlayerEntity = _loc6_.userVo.getHatredEntity();
         if(_loc5_)
         {
            if(_loc5_.position.x < input.position.x)
            {
               _loc3_ = -1;
            }
            ManEntity(input).updateDirection(_loc3_);
            if(input is BoatEntity)
            {
               _loc4_ = _loc5_.position.subtract(ManEntity(input).position);
               _loc2_ = new Vector2D();
               BoatEntity(input).updateDirection3(_loc4_);
            }
         }
      }
      
      protected function startAction(param1:uint) : void
      {
         ManEntity(input).gotoAttack(param1,root2);
      }
      
      protected function onStopAttack(param1:Event) : void
      {
         this.stop();
         if(GameEvent(param1).data.byStop == false)
         {
            this.returnResultToParent(true);
         }
         else
         {
            this.returnResultToParent(false);
         }
      }
      
      override public function stop() : void
      {
         ManEntity(input).removeEventListener("stopAttack",onStopAttack);
         super.stop();
      }
      
      override public function stopBychange(param1:IActionNode) : void
      {
         ManEntity(input).removeEventListener("stopAttack",onStopAttack);
         super.stopBychange(param1);
      }
   }
}

