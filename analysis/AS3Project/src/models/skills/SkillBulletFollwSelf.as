package models.skills
{
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   
   public class SkillBulletFollwSelf extends SkillBullet
   {
      
      public function SkillBulletFollwSelf(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc2_:Vec2 = null;
         super.doAdvanceTime(param1);
         if(this._skillEntity && this._skillEntity.body)
         {
            _loc2_ = this._skillEntity.body.position;
            _loc2_.x = this.man.position.x + this.man.direction * this.cfg.x;
            _loc2_.y = this.man.position.y + this.cfg.y;
            this._skillEntity.body.position = _loc2_;
            this._skillEntity.updateDirection(this.man.direction);
            if(this.man.isDie || this.man.deleted)
            {
               this._skillEntity.destory();
               this.destroy();
            }
         }
      }
      
      override public function destroy() : void
      {
         if(skillParam.cfg.deleteShowRole == 1)
         {
            if(this.man)
            {
               this.man.display.visible = true;
            }
         }
         super.destroy();
      }
   }
}

