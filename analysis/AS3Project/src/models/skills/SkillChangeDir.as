package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillChangeDir extends SkillControl
   {
      
      public function SkillChangeDir(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc3_:Vector2D = null;
         var _loc2_:Vector2D = null;
         super.doAdvanceTime(param1);
         if(this.cfg.locateTarget > 0)
         {
            _loc3_ = getLocalPosition();
            _loc2_ = _loc3_.subtract(this.man.position);
            if(_loc2_.x >= 0)
            {
               this.cfg.cfg.dir = 1;
            }
            else
            {
               this.cfg.cfg.dir = -1;
            }
         }
         if(this.cfg.reverseDir)
         {
            this.cfg.cfg.dir *= -1;
         }
         this.man.updateDirection(this.cfg.dir);
      }
   }
}

