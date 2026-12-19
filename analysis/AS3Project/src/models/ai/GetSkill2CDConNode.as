package models.ai
{
   public class GetSkill2CDConNode extends GetSkill1CDConNode
   {
      
      public function GetSkill2CDConNode()
      {
         super();
      }
      
      override protected function get sk() : Object
      {
         return getCD("effect2");
      }
   }
}

