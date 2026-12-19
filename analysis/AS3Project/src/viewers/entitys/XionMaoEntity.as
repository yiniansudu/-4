package viewers.entitys
{
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import viewers.entitys.horses.HorseEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class XionMaoEntity extends HorseEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _skillConfigVo31:SkillConfigVO;
      
      private var _skillConfigVo4:SkillConfigVO;
      
      public function XionMaoEntity()
      {
         super();
      }
      
      override protected function onAttacking() : void
      {
         var _loc4_:Array = null;
         var _loc3_:PlayerEntity = null;
         var _loc5_:Vector2D = null;
         var _loc2_:Vector2D = null;
         var _loc1_:Number = NaN;
         if(currentActionState == 74)
         {
            _loc4_ = BattleModelManager.getIns().getManInNearViewByX(this,[3013]);
            if(_loc4_.length > 0)
            {
               _loc3_ = _loc4_[0];
               _loc5_ = new Vector2D(this.position.x + direction * 1000,this.position.y);
               if(_loc3_)
               {
                  _loc5_ = _loc3_.position.clone();
               }
               _loc2_ = this.position.subtract(_loc5_);
               _loc1_ = Math.abs(_loc2_.x);
               if(_loc1_ < 350)
               {
                  _loc1_ = 350;
               }
               skillConfigVo.shootSpeedX = _loc1_ / (skillConfigVo.shootTime / 1000) / 3;
            }
         }
         super.onAttacking();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11,param12);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         onAdvanceTimeBefore();
         if(deleted || isDie)
         {
            return;
         }
         super.advanceTime(param1);
         if(currentActionState != 73)
         {
            this._buff_ba_ti = true;
         }
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(!_skillConfigVo4)
         {
            _skillConfigVo4 = _skillConfigVo;
         }
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         this._buff_ba_ti = true;
         if(!_skillConfigVo3)
         {
            _skillConfigVo3 = skillConfigVo;
         }
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2,param3);
         if(_skillConfigVo3 && param3.id == _skillConfigVo3.id)
         {
         }
         if(_skillConfigVo4 && _skillConfigVo4.id == param3.id)
         {
         }
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 731)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override protected function shootEnd() : void
      {
         if(currentActionState == 72)
         {
            clearShoot();
            if(getType() != ManType.SKILL)
            {
            }
            return;
         }
         var _loc1_:Boolean = false;
         if(currentActionState == 73)
         {
            _loc1_ = true;
         }
         super.shootEnd();
         if(_loc1_)
         {
            toEffect31();
         }
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 731)
         {
            _loc1_ = 73;
            _skillConfigVo = getSkillConfigVo(_loc1_);
            if(!_skillConfigVo31)
            {
               _skillConfigVo31 = _skillConfigVo.subs[0];
            }
            return _skillConfigVo31;
         }
         _skillConfigVo = getSkillConfigVo(_loc1_);
         return _skillConfigVo;
      }
      
      private function toEffect31() : void
      {
         if(_actionState == 731)
         {
            return;
         }
         this._buff_ba_ti = false;
         _actionState = 731;
         updateAnimation();
         _nowAnimation.loop = false;
         _isAttack = true;
      }
   }
}

