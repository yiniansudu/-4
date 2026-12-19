package viewers.entitys.man.enemys
{
   public class E3113 extends E3048
   {
      
      public function E3113()
      {
         super();
      }
      
      override public function canAttCollide() : Boolean
      {
         return false;
      }
      
      override public function canCollide() : Boolean
      {
         return false;
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
   }
}

