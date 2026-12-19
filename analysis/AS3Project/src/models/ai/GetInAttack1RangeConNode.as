package models.ai
{
   public class GetInAttack1RangeConNode extends GetInAttackRangeConNode
   {
      
      public function GetInAttack1RangeConNode()
      {
         super();
      }
      
      override protected function initActionName() : void
      {
         super.initActionName();
         _actionName = "attack1";
      }
   }
}

