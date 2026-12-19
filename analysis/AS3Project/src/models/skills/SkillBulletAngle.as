package models.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletAngle extends SkillBullet
   {
      
      public function SkillBulletAngle(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         param2.cfg.dir = 1;
         param2.cfg.arrow = 1;
         super(param1,param2,param3);
      }
      
      override public function onShootBefore() : void
      {
         var _loc4_:* = null;
         var _loc1_:* = null;
         var _loc5_:* = null;
         var _loc3_:* = null;
         super.onShootBefore();
         if(cfg.locateTarget != 0)
         {
            pos = getLocalPosition();
         }
         var _loc2_:Number = skc.shootSpeedX;
         var _loc6_:Number = this.cfg.angle / 180 * 3.141592653589793;
         skc.shootSpeedX = Math.cos(_loc6_) * _loc2_;
         skc.shootSpeedY = Math.sin(_loc6_) * _loc2_;
      }
   }
}

