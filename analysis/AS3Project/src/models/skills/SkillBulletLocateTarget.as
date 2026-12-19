package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletLocateTarget extends SkillBullet
   {
      
      public function SkillBulletLocateTarget(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function onShootBefore() : void
      {
         var _loc4_:* = null;
         var _loc3_:Vector2D = null;
         super.onShootBefore();
         var _loc1_:Vector2D = getLocalPosition();
         if(currTarget)
         {
            if(cfg.cfg.useTargetCenter == 1)
            {
               this.rePosByTargetCenter(_loc1_,this.currTarget);
            }
            else
            {
               this.rePosByLocateCenter(_loc1_,this.currTarget);
            }
         }
         var _loc5_:Vector2D = this.man.position.clone();
         if(cfg.useBulletPosition)
         {
            _loc5_ = this.pos;
         }
         var _loc2_:Number = skc.shootSpeedX;
         if(!_loc1_ || _loc1_.length == 0)
         {
            _loc1_ = this.man.position.clone();
            _loc1_.x += this.man.direction * 1000;
         }
         _loc3_ = _loc1_.subtract(new Vector2D(_loc5_.x + skc.x * this.man.direction,_loc5_.y + skc.y));
         skc.shootSpeedX = Math.cos(_loc3_.angle) * _loc2_;
         skc.shootSpeedY = Math.sin(_loc3_.angle) * _loc2_;
         if(skillParam.useDisAngle)
         {
            skillParam.cfg.startAngle = _loc3_.angle2;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

