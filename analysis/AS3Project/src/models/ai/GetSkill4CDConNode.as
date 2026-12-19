package models.ai
{
   public class GetSkill4CDConNode extends GetSkill1CDConNode
   {
      
      public function GetSkill4CDConNode()
      {
         super();
      }
      
      override protected function get sk() : Object
      {
         return getCD("effect4");
      }
   }
}

