package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3300 extends MonsterEntity
   {
      
      private var shootSpeedX:int = 0;
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo22:SkillConfigVO;
      
      private var _effect2_2:SkillEntity;
      
      public function E3300()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect2_1 && _effect2_1.deleted)
         {
            addEffect2_2();
            _effect2_1 = null;
         }
         if(_effect2_2 && _effect2_2.deleted)
         {
            toIdle();
            _effect2_2 = null;
         }
         super.advanceTime(param1);
      }
      
      private function addEffect2_2() : void
      {
         if(!_skillConfigVo22)
         {
            _skillConfigVo22 = skillConfigVo.clone();
            _skillConfigVo22.shootFrame = -1;
            _skillConfigVo22.shootTime = -1;
         }
         var _loc1_:Vector2D = _effect2_1.position.clone();
         _loc1_.y += 20;
         _effect2_2 = addSKillEntity("effect2_2",_skillConfigVo22,_loc1_,false,this.userVo.campId);
         if(this.body)
         {
            _buff_jing_zu = false;
            _buff_ba_ti = false;
            this.body.position.setxy(_effect2_1.position.x,_effect2_1.position.y - 60);
         }
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(currentActionState == 72)
         {
            if(param1.config.type == 17 || param1.config.type == 171)
            {
               return;
            }
         }
         super.addBuff(param1,param2);
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Vector2D = null;
         var _loc4_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         if(currentActionState == 72)
         {
            _buff_jing_zu = true;
            _buff_ba_ti = true;
            _loc2_ = 1000;
            _loc1_ = this.position.clone();
            _loc4_ = this.userVo.getHatredEntity();
            if(_loc4_)
            {
            }
            if(_loc4_)
            {
               _loc1_.x = _loc4_.position.x;
            }
            if(shootSpeedX == 0)
            {
               shootSpeedX = skillConfigVo.shootSpeedX;
            }
            _loc3_ = _loc1_.subtract(this.position);
            _loc3_.x -= this.direction * 100;
            _loc2_ = Math.abs(_loc3_.x / shootSpeedX * 1000 / 3);
            skillConfigVo.shootTime = _loc2_;
         }
         super.onBeginSkil();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         if(param1 == "effect2_1")
         {
            param7 = param8 = 100;
         }
         var _loc14_:SkillEntity = super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
         if(param1 == "effect2_1")
         {
            _effect2_1 = _loc14_;
            _loc14_.body.shapes.at(0).filter.collisionGroup = 128;
         }
         return _loc14_;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
   }
}

