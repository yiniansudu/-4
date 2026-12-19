package models.ai
{
   import com.game.engine.character.ActionState;
   import models.managers.BattleModelManager;
   
   public class GotoRandAttackAcNode extends GotoAttack1AcNode
   {
      
      public function GotoRandAttackAcNode()
      {
         super();
      }
      
      override protected function startAction(param1:uint) : void
      {
         var _loc2_:Array = data.value;
         var _loc3_:int = BattleModelManager.getIns().getRandom() * _loc2_.length;
         param1 = uint(ActionState.getStateByName(param1[_loc3_]));
         super.startAction(param1);
      }
   }
}

