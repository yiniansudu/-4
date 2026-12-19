package models.ai
{
   public class GetSkill5CDConNode extends GetSkill1CDConNode
   {
      
      public function GetSkill5CDConNode()
      {
         super();
      }
      
      override protected function get sk() : Object
      {
         return getCD("effect5");
      }
   }
}

