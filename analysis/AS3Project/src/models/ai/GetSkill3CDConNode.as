package models.ai
{
   public class GetSkill3CDConNode extends GetSkill1CDConNode
   {
      
      public function GetSkill3CDConNode()
      {
         super();
      }
      
      override protected function get sk() : Object
      {
         return getCD("effect3");
      }
   }
}

