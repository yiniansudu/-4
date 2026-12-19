package models.ai
{
   public class GetInAoyiSkillRangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAoyiSkillRangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "aoyiSkill";
      }
   }
}

