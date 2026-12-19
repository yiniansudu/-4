package models.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillGravity extends SkillControl
   {
      
      public function SkillGravity(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         super.doAdvanceTime(param1);
         if(!man || !man.body)
         {
            this.destroy();
            return;
         }
         man.body.gravMass = 0;
         if(this.cfg.canMoveX)
         {
            man.body.velocity.y = 0;
         }
         else
         {
            man.body.velocity.setxy(0,0);
         }
      }
      
      override public function destroy() : void
      {
         man.backBodyGravity();
         if(man && man.body && cfg.endSpeedY != 0)
         {
            man.body.velocity.setxy(0,cfg.endSpeedY);
         }
         super.destroy();
      }
   }
}

