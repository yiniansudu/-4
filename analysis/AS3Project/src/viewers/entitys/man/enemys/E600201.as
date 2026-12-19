package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E600201 extends MonsterEntity
   {
      
      private var _needD:Boolean;
      
      public function E600201()
      {
         super();
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 41)
         {
            if(_needD)
            {
               BattleModelManager.getIns().levelInfo.addFU(-2);
               goToDie();
               return;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(RoleConfigVO(param1.manConfigVo).typeId == 600301)
         {
            _needD = true;
         }
      }
   }
}

