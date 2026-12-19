package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   
   public class GetInAttackRangeConNode extends ConditionNode
   {
      
      protected var _actionName:String;
      
      public function GetInAttackRangeConNode()
      {
         super();
         initActionName();
      }
      
      protected function initActionName() : void
      {
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Vector.<Entity> = BattleModelManager.getIns().getManInAttackRangeView(input as Entity,_actionName);
         if(_loc1_.length > 0)
         {
            _loc2_ = true;
         }
         return _loc2_;
      }
      
      public function getAttackRange() : Array
      {
         return input.getSkillScope(_actionName);
      }
   }
}

