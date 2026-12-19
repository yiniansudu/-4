package models.skills
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillBulletFollowTarget extends SkillBullet
   {
      
      private var deleted:Boolean;
      
      private var _moveSpeed:Vector2D = new Vector2D();
      
      private var position:Vector2D = new Vector2D();
      
      public function SkillBulletFollowTarget(param1:PlayerEntity, param2:SkillParam, param3:SkillConfigVO)
      {
         super(param1,param2,param3);
      }
      
      override public function destroy() : void
      {
         super.destroy();
         this.deleted = true;
      }
      
      override public function onShootBefore() : void
      {
         super.onShootBefore();
         skc.shootSpeedX = 0;
         this.position.setXY(pos.x,pos.y);
      }
      
      override protected function doAdvanceTime(param1:Number) : void
      {
         var _loc3_:Vec2 = null;
         super.doAdvanceTime(param1);
         if(this.deleted)
         {
            return;
         }
         if(!currTarget)
         {
            checkTarget();
         }
         if(currTarget && (currTarget.isDie || currTarget.deleted))
         {
            currTarget = null;
         }
         if(!currTarget)
         {
            return;
         }
         checkSpeed();
         var _loc2_:SkillEntity = this._skillEntity;
         if(_loc2_ && _loc2_.body)
         {
            _loc3_ = _loc2_.body.position;
            _loc3_.x += this._moveSpeed.x;
            _loc3_.y += this._moveSpeed.y;
            _loc2_.body.position = _loc3_;
         }
         this.position.x += this._moveSpeed.x;
         this.position.y += this._moveSpeed.y;
         if(this._skillEntity && this._skillEntity.body)
         {
            if(this.man.isDie || this.man.deleted)
            {
               this._skillEntity.destory();
               this.destroy();
            }
         }
         else
         {
            this.destroy();
         }
      }
      
      private function checkSpeed() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc2_:Number = NaN;
         if(currTarget)
         {
            _loc3_ = currTarget.position;
            _loc1_ = _loc3_.subtract(this.position);
            _loc2_ = _loc1_.angle;
            this._moveSpeed.setXY(Math.cos(_loc2_) * this.cfg.shootSpeedX,Math.sin(_loc2_) * this.cfg.shootSpeedX);
            this._moveSpeed.x *= 0.033;
            this._moveSpeed.y *= 0.033;
            if(_loc1_.length < this._moveSpeed.length)
            {
               this._moveSpeed.setXY(0,0);
            }
         }
      }
      
      private function checkTarget() : void
      {
         this.getLocalPosition();
      }
   }
}

