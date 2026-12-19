package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import flash.geom.Point;
   import models.ai.acs.FollowAI;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4164 extends MonsterEntity
   {
      
      private var f:FollowAI;
      
      private var _offset:Point;
      
      private var _master:Entity;
      
      private var _lifeTime:int;
      
      private var moveDir:Vector2D = new Vector2D();
      
      public function E4164()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc4_:Vector2D = null;
         var _loc6_:int = 0;
         var _loc10_:Number = NaN;
         var _loc3_:int = 0;
         var _loc2_:Vector2D = null;
         var _loc7_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         super.advanceTime(param1);
         if(_master && _master.body)
         {
            _loc4_ = new Vector2D();
            _loc6_ = 1;
            _loc4_.x = _master.body.position.x + _master.direction * this._offset.x * _loc6_;
            _loc4_.y = _master.body.position.y + this._offset.y;
            _loc10_ = Math.abs(_master.body.velocity.length / 3 * 0.95);
            if(_loc10_ == 0)
            {
               _loc10_ = 10;
            }
            _loc3_ = this._master.direction;
            _loc2_ = _loc4_.subtract(position);
            _loc7_ = _loc2_.length;
            _loc5_ = _loc2_;
            this.moveDir = _loc2_.normalize();
            _loc5_ = _loc5_.multiply(0.1);
            if(this.getIsAttacking() == false)
            {
               if(_loc7_ <= _loc10_)
               {
                  this.updateDirection(_loc3_);
                  this.toIdle();
                  this.setVelocity(0,0);
                  return;
               }
               this.toWalk();
               _loc3_ = _loc2_.x > 0 ? 1 : -1;
               this.updateDirection(_loc3_);
               _loc8_ = this.userVo.walkSpeed * moveDir.x;
               _loc9_ = this.userVo.walkSpeed * moveDir.y;
               this.setVelocity(_loc8_,_loc9_);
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
      }
      
      override public function destory() : void
      {
         super.destory();
         if(f)
         {
            f.destroy();
            f = null;
         }
      }
   }
}

