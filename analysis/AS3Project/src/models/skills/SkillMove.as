package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillMove extends SkillControl
   {
      
      private var changeSpeed:Boolean;
      
      public function SkillMove(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc2_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc6_:Vector2D = null;
         var _loc3_:int = 0;
         _loc2_ = null;
         _loc6_ = null;
         _loc3_ = 0;
         super.doAdvanceTime(param1);
         if(!man.body)
         {
            return;
         }
         if(this.cfg.syncAcState == 1 && this.man && this.currManActionState != this.man.currentActionState)
         {
            this.flagDel();
            return;
         }
         if(cfg.locateTarget > 0 && !changeSpeed)
         {
            changeSpeed = true;
            if(!cfg.fixedSpeed)
            {
               _loc2_ = this.getLocalPosition();
               _loc2_ = this.man.onGetLocalPositionBySkillMove(currTarget,_loc2_);
               if(_loc2_)
               {
                  if(cfg.locateTarget == 25)
                  {
                     _loc2_.y += this.cfg.y;
                  }
                  _loc4_ = cfg.shootSpeedX;
                  _loc6_ = _loc2_.subtract(this.man.position);
                  if(cfg.calSpeedByDistance)
                  {
                     if(cfg.cfg.shootTime < 1)
                     {
                        cfg.cfg.shootTime = 1000;
                     }
                     _loc4_ = _loc6_.length / (cfg.shootTime / 1000) / 3;
                  }
                  cfg.cfg.shootSpeedX = Math.abs(Math.cos(_loc6_.angle) * _loc4_);
                  cfg.cfg.shootSpeedY = Math.sin(_loc6_.angle) * _loc4_;
                  _loc3_ = 1;
                  if(_loc6_.x < 0)
                  {
                     _loc3_ = -1;
                  }
                  this.man.updateDirection(_loc3_);
               }
            }
            else
            {
               _loc2_ = this.getLocalPosition();
               if(_loc2_)
               {
                  if(cfg.locateTarget == 25)
                  {
                     _loc2_.y += this.cfg.y;
                  }
                  _loc6_ = _loc2_.subtract(this.man.position);
                  _loc3_ = 1;
                  if(_loc6_.x < 0)
                  {
                     _loc3_ = -1;
                  }
                  this.man.updateDirection(_loc3_);
               }
            }
         }
         var _loc5_:Vec2 = man.body.velocity.copy();
         _loc5_.x = cfg.shootSpeedX * man.direction;
         _loc5_.y = cfg.shootSpeedY;
         var _loc7_:Vec2 = PlayerEntity(man).maxVelocity;
         _loc7_.x = Math.abs(cfg.shootSpeedX);
         _loc7_.y = Math.abs(_loc5_.y);
         man.setMaterial(0,0);
         this.man.updateBodyVelocityNow(_loc5_);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(cfg && cfg.toClearShoot)
         {
            this.man.toClearShoot();
         }
      }
   }
}

