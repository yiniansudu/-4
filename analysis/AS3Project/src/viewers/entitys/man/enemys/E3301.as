package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.skills.E3301_Attack;
   
   public class E3301 extends MonsterEntity
   {
      
      private var shootSpeedX:int = 0;
      
      private var _totalDamage:int = 0;
      
      private var _totalTempDamage:int = 0;
      
      private var dieNum:int = 0;
      
      private var _effect4:SkillEntity;
      
      private var _effect2_2:SkillEntity;
      
      private var _effect2_1:SkillEntity;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      public function E3301()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_effect4)
         {
            if(_effect4.deleted)
            {
               _effect4 = null;
               this.userVo.updateHP(this._totalDamage * 2.5,false);
               this.display.visible = true;
               this.isUnbeatable = false;
               ApplicationFacade.getInstance().sendNotification("nfAddBoss",this.userVo);
               toIdle();
            }
            return;
         }
         if(currentActionState == 72)
         {
            this._buff_ba_ti = true;
            if(nowAnimation && nowAnimation.currentFrame >= 8)
            {
               addEff2_2();
            }
         }
         if(_effect2_2 && _effect2_2.deleted)
         {
            addEff2_1();
         }
         if(_effect2_1 && _effect2_1.deleted)
         {
            if(this.body)
            {
               this.bodyPosition.setxy(_effect2_1.position.x,_effect2_1.position.y - 40);
            }
            _effect2_2 = null;
            _effect2_1 = null;
            toIdle();
         }
         super.advanceTime(param1);
      }
      
      private function addEff2_1() : void
      {
         if(_effect2_1)
         {
            return;
         }
         var _loc1_:SkillConfigVO = _skillConfigVo2.clone();
         _loc1_.shootTime = -1;
         _effect2_1 = addSKillEntity("effect2_1",_loc1_,_effect2_2.position.clone(),false,this.userVo.campId);
      }
      
      private function addEff2_2() : void
      {
         if(_effect2_2)
         {
            return;
         }
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         var _loc3_:Vector2D = this.position.clone();
         _loc3_.x += this.direction * 100;
         var _loc2_:PlayerEntity = this.userVo.getHatredEntity();
         if(_loc2_)
         {
            _loc3_ = _loc2_.position.clone();
            if(_loc3_.x > this.position.x)
            {
               _loc3_.x -= 100;
            }
            else
            {
               _loc3_.x += 100;
            }
         }
         var _loc1_:Vector2D = _loc3_.subtract(this.position);
         _loc4_.shootSpeedX = Math.abs(Math.cos(_loc1_.angle) * _skillConfigVo2.shootSpeedX);
         _loc4_.shootSpeedY = Math.sin(_loc1_.angle) * _skillConfigVo2.shootSpeedX;
         _loc4_.shootTime = Math.abs(_loc1_.x) / (_loc4_.shootSpeedX / 1000) / 3;
         _effect2_2 = addSKillEntity("effect2_2",_loc4_,this.position.clone(),true,this.userVo.campId);
         _effect2_2.body.shapes.at(0).filter.collisionGroup = 128;
      }
      
      override protected function onBeginSkil() : void
      {
         var _loc2_:Number = NaN;
         var _loc1_:Vector2D = null;
         var _loc4_:PlayerEntity = null;
         var _loc3_:Vector2D = null;
         _effect2_2 = null;
         _effect2_1 = null;
         if(currentActionState == 73)
         {
            _loc2_ = 1000;
            _loc1_ = this.position.clone();
            _loc4_ = this.userVo.getHatredEntity();
            if(_loc4_)
            {
            }
            if(_loc4_)
            {
               _loc1_ = _loc4_.position.clone();
            }
            if(shootSpeedX == 0)
            {
               shootSpeedX = skillConfigVo.shootSpeedX;
            }
            _loc3_ = _loc1_.subtract(this.position);
            skillConfigVo.shootSpeedX = Math.abs(Math.cos(_loc3_.angle) * shootSpeedX);
            skillConfigVo.shootSpeedY = Math.sin(_loc3_.angle) * shootSpeedX;
         }
         super.onBeginSkil();
      }
      
      override public function attacked(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked(param1,param2);
         _totalDamage += param2;
         _totalTempDamage += param2;
         while(_totalTempDamage >= 50)
         {
            _totalTempDamage -= 50;
            this.userVo.AddAtk(1);
         }
      }
      
      override protected function skill2() : void
      {
         if(!_skillConfigVo2)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override public function addSKillEntity(param1:String, param2:SkillConfigVO, param3:Vector2D, param4:Boolean, param5:int, param6:int = 1, param7:int = 2, param8:int = 2, param9:int = -1, param10:Class = null, param11:int = 0, param12:Boolean = false, param13:Object = null) : SkillEntity
      {
         var _loc14_:Class = null;
         if(currentActionState == 73)
         {
            _loc14_ = E3301_Attack;
         }
         if(param1 == "effect2_2")
         {
            param7 = 80;
            param8 = 70;
         }
         return super.addSKillEntity(param1,param2,param3,param4,param5,param6,param7,param8,param9,_loc14_,param11);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState >= 72)
         {
            _buff_ba_ti = false;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function setToDie() : void
      {
         dieNum = dieNum + 1;
         if(dieNum == 1)
         {
            this.userVo.isDie = false;
            this.userVo.updateHP(1,false);
            clearStiff();
            _effect4 = addSKillEntity("effect4",manConfigVo.skills["effect1"],this.position,false,0);
            this.display.visible = false;
            isUnbeatable = true;
         }
         else
         {
            super.setToDie();
         }
      }
   }
}

