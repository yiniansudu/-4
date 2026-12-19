package models.ai
{
   public class GetInSkill1RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill1RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "effect1";
      }
   }
}

