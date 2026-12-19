package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3851 extends MonsterEntity
   {
      
      public function E3851()
      {
         super();
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(!BattleModelManager.isAttack(_attackSkillConfigvo,_attackUserVo,false))
         {
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(!BattleModelManager.isAttack(param2,_attackUserVo,false))
         {
            param1 = 0;
         }
         return super.onHurtCalDamageAfter(param1,param2);
      }
   }
}

