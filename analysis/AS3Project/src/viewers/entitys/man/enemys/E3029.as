package viewers.entitys.man.enemys
{
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E3029 extends MonsterEntity
   {
      
      private var _attack1_1:SkillEntity;
      
      private var _summonMonster:int = 3049;
      
      public function E3029()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         param1 = 41;
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
   }
}

