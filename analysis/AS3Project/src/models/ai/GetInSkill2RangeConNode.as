package models.ai
{
   public class GetInSkill2RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInSkill2RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "effect2";
      }
   }
}

