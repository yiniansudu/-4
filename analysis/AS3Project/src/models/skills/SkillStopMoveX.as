package models.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillStopMoveX extends SkillControl
   {
      
      public function SkillStopMoveX(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         super.doAdvanceTime(param1);
      }
   }
}

