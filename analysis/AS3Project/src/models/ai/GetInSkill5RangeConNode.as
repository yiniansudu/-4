package models.ai
{
   public class GetInSkill5RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill5RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "effect5";
      }
   }
}

