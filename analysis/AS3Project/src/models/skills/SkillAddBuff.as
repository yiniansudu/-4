package models.skills
{
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillAddBuff extends SkillControl
   {
      
      public function SkillAddBuff(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         super.doAdvanceTime(param1);
         if(man && (man.isDie || man.deleted))
         {
            return;
         }
         BuffModelManager.getIns().createBuff(this.cfg.buffIds,null,1,man.userVo);
         if(cfg.buffId_has_interval)
         {
            this.skc.getRealLevel;
            _loc2_ = [];
            _loc4_ = 0;
            while(_loc4_ < cfg.buffId_has_interval.length)
            {
               _loc3_ = cfg.buffId_has_interval[_loc4_] * 100 + this.skc.getRealLevel;
               _loc2_.push(_loc3_);
               _loc4_++;
            }
            BuffModelManager.getIns().createBuff(_loc2_,null,1,man.userVo);
         }
      }
   }
}

