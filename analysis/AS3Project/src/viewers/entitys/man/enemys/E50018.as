package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E50018 extends MonsterEntity
   {
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _sk2:SkillEntity;
      
      private var _sk3:Boolean;
      
      public function E50018()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _skillConfigVo2 = skillConfigVo;
      }
      
      override protected function skill3() : void
      {
         _sk3 = false;
         super.skill3();
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         if(getType() != ManType.SKILL)
         {
         }
         if(_actionState != 71)
         {
            toIdle();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:PlayerEntity = null;
         super.advanceTime(param1);
         if(_sk2)
         {
            if(_sk2.shootNowTime >= _skillConfigVo2.shootTime / 2)
            {
               _sk2.reVel(-_sk2.direction);
               _sk2 = null;
            }
         }
         if(_actionState == 73)
         {
            if(_nowAnimation.currentFrame >= 45 && _sk3 == false)
            {
               _sk3 = true;
               _loc2_ = this.bodyPosition.x;
               _loc3_ = this.userVo.getHatredEntity();
               if(_loc3_)
               {
                  _loc2_ = _loc3_.position.x - _loc3_.direction * 50;
                  if(_loc2_ < this.screenRange.x + 50)
                  {
                     _loc2_ = this.screenRange.x + 50;
                  }
                  else if(_loc2_ > this.screenRange.x + this.screenRange.width - 50)
                  {
                     _loc2_ = this.screenRange.x + this.screenRange.width - 50;
                  }
               }
               this.userVo.getHatredEntity();
               this.bodyPosition.setxy(_loc2_,this.bodyPosition.y - 1);
               updateManDir(_loc3_);
            }
         }
      }
      
      protected function updateManDir(param1:PlayerEntity) : void
      {
         var _loc2_:int = 1;
         if(param1)
         {
            if(param1.position.x < this.bodyPosition.x)
            {
               _loc2_ = -1;
            }
            this.updateDirection(_loc2_);
         }
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10);
         if(_actionState == 72)
         {
            _sk2 = _loc14_;
         }
         return _loc14_;
      }
   }
}

