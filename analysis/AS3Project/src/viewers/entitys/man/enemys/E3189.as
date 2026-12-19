package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.others.BuffEffectEntity;
   
   public class E3189 extends MonsterEntity
   {
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var _eff3:Boolean;
      
      private var _skillConfigVo2:SkillConfigVO;
      
      private var _eff2:Boolean;
      
      private var _eff2s:Array;
      
      public function E3189()
      {
         super();
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(currentActionState == 72)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 12)
            {
               startEff2();
            }
            if(_nowAnimation && _nowAnimation.currentFrame >= 183)
            {
               endEff2();
            }
         }
         else if(currentActionState == 73)
         {
            if(_nowAnimation && _nowAnimation.currentFrame >= 12)
            {
               addeffect3_3();
            }
         }
      }
      
      private function endEff2() : void
      {
         var _loc5_:int = 0;
         var _loc3_:SkillConfigVO = null;
         var _loc4_:Vector2D = null;
         var _loc1_:Vector2D = null;
         var _loc2_:Vector2D = null;
         if(_eff2s)
         {
            _loc5_ = 0;
            while(_loc5_ < _eff2s.length)
            {
               _loc3_ = _skillConfigVo2.subs[0].clone();
               _loc4_ = _eff2s[_loc5_].position;
               _loc1_ = this.position.clone();
               _loc1_.y -= 50;
               _loc2_ = _loc1_.subtract(_loc4_);
               _loc3_.shootTime = Math.abs(_loc2_.length) / _loc3_.shootSpeedX * 1000 / 3;
               _loc2_.normalize();
               _loc3_.shootSpeedY = Math.sin(_loc2_.angle) * _loc3_.shootSpeedX;
               _loc3_.shootSpeedX = Math.cos(_loc2_.angle) * _loc3_.shootSpeedX;
               _loc3_.shootSpeedX = Math.abs(_loc3_.shootSpeedX);
               _loc3_.shootSpeedX *= -1;
               addSKillEntity("effect2_1",_loc3_,_loc4_,true,this.userVo.campId);
               SkillEntity(_eff2s[_loc5_]).destory();
               _loc5_++;
            }
            _eff2s.length = 0;
            _eff2s = null;
         }
      }
      
      override protected function onBeginSkil() : void
      {
         super.onBeginSkil();
      }
      
      override protected function skill1() : void
      {
         super.skill1();
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         if(!_skillConfigVo2 && skillConfigVo)
         {
            _skillConfigVo2 = skillConfigVo;
         }
         _eff2 = false;
         _eff2s = [];
      }
      
      private function startEff2() : void
      {
         var _loc2_:int = 0;
         if(_eff2)
         {
            return;
         }
         _eff2 = true;
         var _loc1_:Array = [12,61,112];
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            GameFrame.juggler.delayCall(addeffect2_1,(_loc1_[_loc2_] - 12) * 33);
            _loc2_++;
         }
      }
      
      private function addeffect2_1() : void
      {
         var _loc3_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc5_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc3_)
         {
            _loc5_ = _loc3_.position.clone();
         }
         var _loc2_:Vector2D = _loc5_.subtract(this.position);
         var _loc4_:SkillConfigVO = _skillConfigVo2.clone();
         _loc4_.shootTime = Math.abs(_loc2_.length) / _loc4_.shootSpeedX * 1000 / 3;
         if(_loc4_.shootTime > 1800)
         {
            _loc4_.shootTime = 1800;
         }
         _loc2_.normalize();
         _loc4_.shootSpeedY = Math.sin(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.cos(_loc2_.angle) * _loc4_.shootSpeedX;
         _loc4_.shootSpeedX = Math.abs(_loc4_.shootSpeedX);
         var _loc1_:SkillEntity = addSKillEntity("effect2_1",_loc4_,this.position.clone(),true,this.userVo.campId);
         GameFrame.juggler.delayCall(addeffect2_2,_loc4_.shootTime,_loc1_);
      }
      
      private function addeffect2_2(param1:SkillEntity) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo2.clone();
         _loc2_.shootTime = -1;
         _loc2_.x = _loc2_.y = 0;
         var _loc4_:Vector2D = param1.position;
         var _loc3_:SkillEntity = addSKillEntity("effect2_2",_loc2_,_loc4_,true,this.userVo.campId);
         _eff2s.push(_loc3_);
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         if(!_skillConfigVo3 && skillConfigVo)
         {
            _skillConfigVo3 = skillConfigVo;
         }
         _eff3 = false;
      }
      
      private function addeffect3_3() : void
      {
         if(_eff3)
         {
            return;
         }
         _eff3 = true;
         var _loc1_:PlayerEntity = this.userVo.getHatredEntity();
         var _loc2_:Vector2D = new Vector2D(this.position.x + direction * 100,this.position.y);
         if(_loc1_)
         {
            _loc2_ = _loc1_.position.clone();
         }
         _loc2_.y = this.position.y;
         addSKillEntity("effect3_3",_skillConfigVo3,_loc2_,false,this.userVo.campId);
         GameFrame.juggler.delayCall(addeffect3_1,825,_loc2_);
      }
      
      private function addeffect3_1(param1:Vector2D) : void
      {
         if(isDie || deleted)
         {
            return;
         }
         addSKillEntity("effect3_1",_skillConfigVo3,param1,false,this.userVo.campId);
      }
      
      override public function addBuff(param1:BuffVO, param2:BuffEffectEntity) : void
      {
         if(deleted || isDie || currentActionState == 74 && (param1.config.type == 17 || param1.config.type == 171))
         {
            return;
         }
         super.addBuff(param1,param2);
      }
      
      override public function delBuff(param1:BuffVO) : void
      {
         if(deleted || isDie || currentActionState == 74 && (param1.config.type == 17 || param1.config.type == 171))
         {
            return;
         }
         super.delBuff(param1);
      }
      
      override public function destory() : void
      {
         var _loc1_:int = 0;
         super.destory();
         if(_eff2s)
         {
            if(_eff2s.length > 0)
            {
               _loc1_ = 0;
               while(_loc1_ < _eff2s.length)
               {
                  BattleModelManager.getIns().removeEntityByUid(Entity(_eff2s[_loc1_]).Id,true);
                  _loc1_++;
               }
            }
         }
      }
   }
}

