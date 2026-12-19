package models.ai
{
   import com.game.engine.ai.behaviors.node.ConditionNode;
   
   public class GetCanSkillConNode extends ConditionNode
   {
      
      public function GetCanSkillConNode()
      {
         super();
      }
      
      override public function checkCondition() : Boolean
      {
         return Boolean(input.CanSkill());
      }
   }
}

