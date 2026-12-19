package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   import viewers.entitys.Entity;
   
   public class GetNoAttackingConNode extends ConditionNode
   {
      
      public function GetNoAttackingConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         var _loc1_:Boolean = Boolean(Entity(input).getAttacking());
         return !_loc1_;
      }
   }
}

