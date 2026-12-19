package viewers.entitys.man.enemys.skills
{
   import com.game.engine.animation.IAnimatable;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.utils.Vector2D;
   import com.wdcgame.steering.CarBase;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class SeekSkillBySpeed implements IAnimatable
   {
      
      private var isDie:Boolean;
      
      private var deleted:Boolean;
      
      private var skillConfigVo:SkillConfigVO;
      
      private var _mans:Array = [];
      
      private var sk:SkillEntity;
      
      private var cars2:Array = [];
      
      private var campId:int;
      
      private var speed:Number;
      
      public function SeekSkillBySpeed(param1:Vector2D, param2:PlayerEntity, param3:int, param4:SkillConfigVO, param5:SkillEntity, param6:int, param7:Number)
      {
         super();
         this.campId = param6;
         this.sk = param5;
         this.skillConfigVo = param4;
         this.speed = param7;
         if(param2)
         {
            this.createRole(param1,param2,[0,0],param3);
         }
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc3_:CarBase = null;
         var _loc2_:SkillEntity = null;
         var _loc5_:int = 0;
         var _loc4_:* = -1;
         while(_loc5_ < this.cars2.length)
         {
            _loc3_ = cars2[_loc5_][0];
            _loc3_.advanceTime(param1 / 1000);
            _loc2_ = cars2[_loc5_][1];
            if(!_loc2_)
            {
               return;
            }
            _loc3_.seek(new Vector2D(_loc3_.end.x,_loc3_.end.y - 30));
            if(_loc2_.body)
            {
               _loc2_.body.rotation = _loc3_.Velocity.angle;
               _loc2_.body.position.setxy(_loc3_.Position.x,_loc3_.Position.y);
            }
            else
            {
               _loc4_ = _loc5_;
            }
            _loc5_++;
         }
         if(_loc4_ != -1)
         {
            this.cars2.splice(_loc4_,1);
         }
         if(this.cars2.length == 0)
         {
            this.skillConfigVo = null;
         }
      }
      
      private function createRole(param1:Vector2D, param2:Entity, param3:Array, param4:int) : void
      {
         if(this.isDie || this.deleted)
         {
            return;
         }
         var _loc6_:CarBase = new CarBase();
         _loc6_.Position = new Vector2D(param1.x + param4 * this.skillConfigVo.x,param1.y + this.skillConfigVo.y);
         _loc6_.MaxSpeed = this.speed;
         _loc6_.Velocity = new Vector2D(this.speed / 2 * param4,0);
         _loc6_.MaxForce = 50;
         _loc6_.mass = 1;
         _loc6_.end = param2.position;
         var _loc5_:SkillEntity = this.sk;
         this.cars2.push([_loc6_,_loc5_]);
      }
      
      private function getPos() : Array
      {
         var _loc3_:Entity = null;
         var _loc2_:* = null;
         var _loc1_:* = null;
         var _loc6_:int = 0;
         var _loc5_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2();
         if(this.campId == 2)
         {
            _loc5_ = BattleModelManager.getIns().getCamp1();
         }
         var _loc4_:Array = [];
         _loc6_ = 0;
         for(; _loc6_ < _loc5_.length; _loc6_++)
         {
            _loc3_ = _loc5_[_loc6_] as Entity;
            if(!(!_loc3_ || _loc3_ is RoleEntity == false))
            {
               if(_loc3_ is RoleEntity)
               {
                  if(_loc3_.isDie || _loc3_.Enabled == false || _loc3_.isHide)
                  {
                     continue;
                  }
               }
               if(_loc3_ && _mans.indexOf(_loc3_) == -1)
               {
                  _loc4_.push(_loc3_);
                  _mans.push(_loc3_);
                  break;
               }
            }
         }
         return _loc4_;
      }
      
      public function destroy() : void
      {
         var _loc1_:SkillEntity = null;
         var _loc3_:int = 0;
         var _loc2_:int = -1;
         while(_loc3_ < this.cars2.length)
         {
            _loc1_ = cars2[_loc3_][1];
            if(_loc1_)
            {
               _loc1_.destory();
            }
            _loc3_++;
         }
      }
   }
}

