package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class SkillJump extends SkillControl
   {
      
      private var jumped:Boolean;
      
      public function SkillJump(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function start() : void
      {
         super.start();
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Vector2D = null;
         var _loc6_:Boolean = false;
         super.doAdvanceTime(param1);
         if(!man || !man.body)
         {
            this.destroy();
            return;
         }
         var _loc4_:Vec2 = man.body.velocity.copy();
         if(!jumped)
         {
            jumped = true;
            _loc4_.x = cfg.shootSpeedX * man.direction;
            _loc4_.y = cfg.shootSpeedY;
            if(cfg.jumpDown)
            {
               RoleEntity(man).JumpDown();
            }
         }
         var _loc5_:Vec2 = PlayerEntity(man).maxVelocity;
         _loc5_.x = Math.abs(cfg.shootSpeedX);
         if(cfg.targetFixedPos && cfg.targetFixedPos.length == 2)
         {
            _loc2_ = true;
            _loc3_ = this.man.position.subtract(new Vector2D(cfg.targetFixedPos[0],cfg.targetFixedPos[1]));
            _loc5_.x = Math.abs(_loc3_.x) / (cfg.shootTime / 1000);
            if(cfg.changeDir)
            {
               _loc6_ = true;
            }
            if(_loc6_)
            {
               if(_loc3_.x < 0)
               {
                  man.updateDirection(1);
               }
               else if(_loc3_.x >= 0)
               {
                  man.updateDirection(-1);
               }
            }
         }
         else if(cfg.locateTarget > 0)
         {
            _loc2_ = true;
            _loc3_ = getLocalPosition().subtract(this.man.position);
            _loc5_.x = Math.abs(_loc3_.x) / (cfg.shootTime / 1000);
            if(_loc3_.x < 0)
            {
               man.updateDirection(-1);
            }
            else if(_loc3_.x >= 0)
            {
               man.updateDirection(1);
            }
         }
         if(_loc2_)
         {
            _loc4_.x = _loc5_.x * man.direction;
         }
         this.man.updateBodyVelocityNow(_loc4_);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.man.toClearShoot();
      }
   }
}

