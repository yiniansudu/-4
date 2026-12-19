package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.ai.acs.FollowAI;
   import models.vo.ManConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3766 extends MonsterEntity
   {
      
      private var _master:Entity;
      
      private var _offset:Point;
      
      private var f:FollowAI;
      
      public function E3766()
      {
         super();
      }
      
      override public function setUserVo(param1:UserVO, param2:ManConfigVO) : void
      {
         param1.isWuDi = true;
         super.setUserVo(param1,param2);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 74)
         {
            this.display.visible = true;
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 73)
         {
            this.toIdle();
            this.display.visible = false;
            return;
         }
         if(currentActionState == 74)
         {
            this.toIdle();
            this.toAttack(71);
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc9_:Number = NaN;
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc8_:Number = NaN;
         super.advanceTime(param1);
         if(_master && _master.body)
         {
            _loc4_ = new Vector2D();
            _loc6_ = 1;
            _loc4_.x = _master.body.position.x + _master.direction * this._offset.x * _loc6_;
            _loc4_.y = _master.body.position.y + this._offset.y;
            _loc9_ = Math.abs(_master.body.velocity.length / 3 * 0.95);
            if(_loc9_ == 0)
            {
               _loc9_ = 10;
            }
            _loc3_ = this._master.direction;
            _loc2_ = _loc4_.subtract(position);
            _loc7_ = Math.abs(_loc2_.x);
            _loc5_ = _loc2_;
            _loc5_ = _loc5_.multiply(0.1);
            if(this.getIsAttacking() == false)
            {
               if(_loc7_ <= 50)
               {
                  this.updateDirection(_loc3_);
                  this.toIdle();
                  this.setVelocity(0,0);
                  return;
               }
               this.toWalk();
               _loc3_ = _loc2_.x > 0 ? 1 : -1;
               this.updateDirection(_loc3_);
               _loc8_ = this.userVo.walkSpeed * _loc3_;
               this.setVelocity(_loc8_,0);
            }
            if(_loc5_.length > _loc7_)
            {
               _loc5_.x = _loc5_.y = 0;
            }
         }
      }
      
      public function Follow(param1:Entity, param2:Point) : void
      {
         this._offset = param2;
         this._master = param1;
         f = new FollowAI(this,this._master.position,this._master.entitieId);
      }
      
      override public function get isHide() : Boolean
      {
         return true;
      }
   }
}

