package viewers.component
{
   import models.vo.MonsterBirthVO;
   
   public class CreateMonsterTrigger extends Trigger
   {
      
      public var monsterBirths:Vector.<MonsterBirthVO>;
      
      public function CreateMonsterTrigger()
      {
         super();
      }
      
      override public function draw() : void
      {
      }
      
      override public function initialization() : void
      {
         super.initialization();
      }
   }
}

