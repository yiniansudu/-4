package viewers.entitys.weapons
{
   public class JiuYou2Entity extends JiuYouEntity
   {
      
      public function JiuYou2Entity()
      {
         super();
      }
      
      override protected function getRoleBuff() : Array
      {
         return [230015,80165];
      }
      
      override protected function getMonsterBuff() : Array
      {
         return [230016,80164];
      }
   }
}

