package viewers.entitys.man.skills.yt2
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill4
   {
      
      private var man:RoleEntity;
      
      private var _sks:Array = [];
      
      private var target:Entity;
      
      private var w:Number = 270;
      
      private var h:Number = 340;
      
      private var sonMoveSpeed:Number = 300;
      
      private var _moveSpeed:Vector2D = new Vector2D();
      
      private var moveTime:Number;
      
      private var position:Vector2D = new Vector2D();
      
      private var isFirst:Boolean = true;
      
      private var deleted:Boolean;
      
      public function Skill4(param1:RoleEntity)
      {
         super();
         this.man = param1;
      }
      
      public function addSKillEntity(param1:SkillEntity) : void
      {
         this._sks.push(param1);
         position.setXY(man.position.x,man.position.y);
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc5_:int = 0;
         var _loc2_:SkillEntity = null;
         _loc5_ = 0;
         _loc2_ = null;
         var _loc4_:Vec2 = null;
         if(this.deleted)
         {
            return;
         }
         if(!target && this._sks.length >= 2)
         {
            checkTarget();
         }
         if(target && (target.isDie || target.deleted))
         {
            target = null;
         }
         if(!target)
         {
            return;
         }
         if(target.notYutuSkill4)
         {
            target = null;
            return;
         }
         if(target && isFirst)
         {
            isFirst = false;
            this.position.setXY(this.target.position.x,this.target.position.y);
            _loc5_ = 0;
            while(_loc5_ < this._sks.length)
            {
               _loc2_ = this._sks[_loc5_];
               if(_loc2_ && !_loc2_.body)
               {
                  this.destroy();
                  return;
               }
               _loc2_.body.position.setxy(this.position.x,this.position.y);
               _loc5_++;
            }
         }
         checkSpeed();
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < this._sks.length)
         {
            _loc2_ = this._sks[_loc5_];
            if(!_loc2_.body)
            {
               _loc3_++;
            }
            else
            {
               _loc4_ = _loc2_.body.position;
               _loc4_.x = _loc4_.x + this._moveSpeed.x;
               _loc4_.y += this._moveSpeed.y;
               _loc2_.body.position = _loc4_;
            }
            _loc5_++;
         }
         if(_loc3_ >= this._sks.length)
         {
            this.target = null;
            this._sks.length = 0;
         }
         this.position.x += this._moveSpeed.x;
         this.position.y += this._moveSpeed.y;
         if(moveTime > 0)
         {
            moveTime -= param1;
         }
      }
      
      private function checkSpeed() : void
      {
         var _loc3_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc2_:Number = NaN;
         if(target)
         {
            _loc3_ = target.position;
            _loc1_ = _loc3_.subtract(this.position);
            _loc2_ = _loc1_.angle;
            this._moveSpeed.setXY(Math.cos(_loc2_) * this.sonMoveSpeed,Math.sin(_loc2_) * this.sonMoveSpeed);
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
         target = BattleModelManager.getIns().getManInNearViewBossFrist(this._sks[0],[]);
      }
      
      public function getTarget() : Entity
      {
         target = BattleModelManager.getIns().getManInNearViewBossFrist(this.man,[]);
         return this.target;
      }
      
      public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillEntity = null;
         this.target = null;
         _loc2_ = 0;
         while(_loc2_ < this._sks.length)
         {
            _loc1_ = this._sks[_loc2_];
            _loc1_.destory();
            _loc2_++;
         }
         this._sks.length = 0;
         this.deleted = true;
      }
   }
}

