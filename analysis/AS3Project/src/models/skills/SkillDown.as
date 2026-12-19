package models.skills
{
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillDown extends SkillControl
   {
      
      public function SkillDown(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function start() : void
      {
         super.start();
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         super.doAdvanceTime(param1);
         if(!man || !man.body)
         {
            return;
         }
         var _loc2_:Vec2 = man.body.velocity.copy();
         _loc2_.x = cfg.shootSpeedX * man.direction;
         _loc2_.y = cfg.shootSpeedY;
         var _loc3_:Vec2 = PlayerEntity(man).maxVelocity;
         _loc3_.x = Math.abs(cfg.shootSpeedX);
         _loc3_.y = Math.abs(_loc2_.y);
         man.setMaterial(0,0);
         this.man.updateBodyVelocityNow(_loc2_);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.man.toClearShoot();
      }
   }
}

