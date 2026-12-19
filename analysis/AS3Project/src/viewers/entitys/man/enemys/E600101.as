package viewers.entitys.man.enemys
{
   import models.managers.BattleModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E600101 extends MonsterEntity
   {
      
      private var _needD:Boolean;
      
      public function E600101()
      {
         super();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(RoleConfigVO(param1.manConfigVo).typeId == 600301)
         {
            _needD = true;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 41)
         {
            if(_needD)
            {
               BattleModelManager.getIns().levelInfo.addFU(-1);
               goToDie();
               return;
            }
         }
         super.onAnimationPlayComplete();
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return this.isKillBySelf;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(this.isKillBySelf)
         {
            super.checkZhaoHuan(param1);
         }
      }
   }
}

