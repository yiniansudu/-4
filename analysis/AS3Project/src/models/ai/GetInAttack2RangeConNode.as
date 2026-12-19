package models.ai
{
   public class GetInAttack2RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAttack2RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "attack2";
      }
   }
}

