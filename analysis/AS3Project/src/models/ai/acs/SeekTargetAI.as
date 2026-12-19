package models.ai.acs
{
   import com.game.engine.animation.IAnimatable;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   
   public class SeekTargetAI implements IAnimatable
   {
      
      private var _master:Entity;
      
      private var _offset:Point;
      
      private var me:RoleEntity;
      
      public function SeekTargetAI(param1:RoleEntity, param2:Entity, param3:Point)
      {
         super();
         this.me = param1;
         this._master = param2;
         this._offset = param3;
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = Number(this.me.userVo.walkSpeed || 200);
         if(_master && _master.body)
         {
            _loc4_ = new Vector2D();
            _loc6_ = 1;
            _loc4_.x = _master.body.position.x + _master.direction * this._offset.x * _loc6_;
            _loc4_.y = _master.body.position.y + this._offset.y;
            _loc3_ = this._master.direction;
            _loc2_ = _loc4_.subtract(this.me.position);
            _loc7_ = Math.abs(_loc2_.x);
            _loc5_ = _loc2_;
            _loc5_ = _loc5_.multiply(0.1);
            if(this.me.getIsAttacking() == false)
            {
               if(_loc7_ <= 50)
               {
                  this.me.updateDirection(_loc3_);
                  return;
               }
               _loc3_ = _loc2_.x > 0 ? 1 : -1;
               this.me.updateDirection(_loc3_);
               _loc8_ = _loc9_ * _loc3_;
               this.me.body.velocity.setxy(_loc8_,0);
            }
         }
         else
         {
            if(this.me.screenRange)
            {
               if(this.me.position.x + 100 >= this.me.screenRange.x + this.me.screenRange.width)
               {
                  this.me.updateDirection(-1);
               }
               else if(this.me.position.x - 100 <= 0)
               {
                  this.me.updateDirection(1);
               }
            }
            this.me.body.velocity.setxy(_loc9_ * this.me.direction,0);
         }
      }
      
      public function destroy() : void
      {
      }
   }
}

