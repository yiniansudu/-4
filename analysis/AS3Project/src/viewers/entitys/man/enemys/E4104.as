package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4104 extends MonsterEntity
   {
      
      private var _seekTarget:PlayerEntity;
      
      private var _seekTime:Number;
      
      private var skill2SeekTime:Number;
      
      private var skill2SeekOffset:Array;
      
      private var skill2StayTime:Number;
      
      private var _stayTime:Number;
      
      private var _effect3_1Frame:int;
      
      private var _effect3_1Total:int;
      
      private var _skillConfigVo3:SkillConfigVO;
      
      private var skill3Time:int = 3000;
      
      private var skill3Offset:Array = [0,0];
      
      private var _effect3_1s:Array = [];
      
      private var _effect3_1Time:int;
      
      private var e4105:E4105;
      
      private var skill2DelaySeekTime:Number;
      
      private var _seekDelay:Number;
      
      private var skill4DelayTime:Number;
      
      private var isSkill4:Boolean;
      
      private var isSkill2:Boolean;
      
      private var skill4DelayTimeMax:Number;
      
      private var skill2SeekSpeed:Number;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var isDead:Boolean;
      
      private var _deadTime:int;
      
      public function E4104()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill2SeekSpeed = this.userVo.configVo.param2.skill2.seekSpeed;
               this.skill2DelaySeekTime = this.userVo.configVo.param2.skill2.delaySeekTime;
               this.skill2SeekTime = this.userVo.configVo.param2.skill2.seekTime;
               this.skill2StayTime = this.userVo.configVo.param2.skill2.stayTime;
               this.skill2SeekOffset = this.userVo.configVo.param2.skill2.offset;
               this.skill3Offset = this.userVo.configVo.param2.skill3.offset;
               this.skill3Time = this.userVo.configVo.param2.skill3.time;
               this.skill4DelayTimeMax = this.userVo.configVo.param2.skill4.delayTime;
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(isNaN(skill2DelaySeekTime))
         {
            skill2DelaySeekTime = 300;
         }
         if(isNaN(skill2SeekTime))
         {
            skill2SeekTime = 3000;
            skill2StayTime = 500;
            skill2SeekOffset = [0,0];
         }
         if(isNaN(this.skill2SeekSpeed))
         {
            this.skill2SeekSpeed = this.userVo.walkSpeed;
         }
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         if(!isNaN(birthAddBuffId))
         {
            BuffModelManager.getIns().createBuff([birthAddBuffId],null,1,this.userVo);
         }
      }
      
      override protected function onCalDamage(param1:int, param2:UserVO, param3:SkillConfigVO) : int
      {
         var _loc4_:int = super.onCalDamage(param1,param2,param3);
         if(_attackUserVo && _attackUserVo.type == "role")
         {
            _loc4_ *= this.roleDmgRatio;
         }
         else if(_attackUserVo && _attackUserVo.type == ManType.HORSE)
         {
            _loc4_ *= this.horseRatio;
         }
         return _loc4_;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc9_:Vector2D = null;
         var _loc8_:Number = NaN;
         var _loc7_:Vector2D = null;
         var _loc5_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc9_ = null;
         _loc7_ = null;
         var _loc6_:Vector2D = null;
         var _loc4_:Vector2D = null;
         super.advanceTime(param1);
         if(isDie || deleted || !body)
         {
            return;
         }
         if(_seekDelay > 0)
         {
            _seekDelay -= param1;
         }
         if(_seekTime > 0 && _seekDelay <= 0)
         {
            _seekTime -= param1;
            if(_seekTarget)
            {
               _loc9_ = _seekTarget.position.clone();
               _loc9_.x = _loc9_.x + this.direction * skill2SeekOffset[0];
               _loc9_.y += skill2SeekOffset[1];
               _loc8_ = this.skill2SeekSpeed;
               _loc7_ = _loc9_.subtract(this.position);
               _loc5_ = _loc7_.length / _loc8_;
               _loc5_ = Math.min(1,_loc5_);
               _loc2_ = _loc8_ * Math.cos(_loc7_.angle) * _loc5_;
               _loc3_ = _loc8_ * Math.sin(_loc7_.angle) * _loc5_;
               if(_loc5_ == 1)
               {
                  this.updateDirection(_loc7_.x > 0 ? 1 : -1);
               }
               this.body.velocity.setxy(0,_loc3_);
            }
            if(_seekTime <= 0)
            {
               _stayTime = skill2StayTime;
               this.setVelocity(0,0);
               if(body)
               {
                  body.velocity.setxy(0,0);
               }
            }
         }
         if(_stayTime > 0)
         {
            _stayTime -= param1;
            if(_stayTime <= 0)
            {
               removeai();
               isSkill2 = true;
               toIdle();
               this.setVelocity(0,0);
               if(body)
               {
                  body.velocity.setxy(0,0);
               }
               this.backBodyGravity();
               if(_seekTarget)
               {
                  _loc9_ = _seekTarget.position.clone();
                  _loc9_.x = _loc9_.x + this.direction * skill2SeekOffset[0];
                  _loc9_.y += skill2SeekOffset[1];
                  _loc7_ = _loc9_.subtract(this.position);
                  if(_loc7_.x < 0)
                  {
                     setDirection(-1);
                  }
                  else
                  {
                     setDirection(1);
                  }
               }
               toAttack(42);
            }
         }
         if(_effect3_1Total > 0)
         {
            _effect3_1Frame = _effect3_1Frame - 1;
            if(_effect3_1Frame <= 0)
            {
               _effect3_1Frame = 7;
               _effect3_1Total = _effect3_1Total - 1;
               addEffect3_1();
            }
         }
         if(_effect3_1Time > 0)
         {
            _effect3_1Time -= param1;
            if(_effect3_1Time <= 0)
            {
               removeEffect31();
            }
         }
         if(!e4105)
         {
            e4105 = BattleModelManager.getIns().getPlayerByEntityChar(4105) as E4105;
         }
         if(skill4DelayTime > 0)
         {
            skill4DelayTime -= param1;
            if(skill4DelayTime <= 0)
            {
               if(e4105)
               {
                  _loc4_ = e4105.position.clone();
                  if(e4105.currentActionState == 1)
                  {
                     _loc6_ = this.position.clone();
                  }
               }
               if(_loc4_ && body)
               {
                  body.position.x = _loc4_.x;
               }
               if(_loc6_ && e4105.body)
               {
                  e4105.body.position.x = _loc6_.x;
               }
            }
         }
         if(isSkill4 && currentActionState != 74)
         {
            resumeai();
            isSkill4 = false;
         }
         if(isSkill2 && currentActionState != 42)
         {
            resumeai();
            isSkill2 = false;
         }
         if(_deadTime > 0)
         {
            _deadTime -= param1;
            if(_deadTime <= 0 && !deleted)
            {
               this.destory();
            }
         }
      }
      
      private function addEffect3_1() : void
      {
         var _loc2_:Vector2D = this.position.clone();
         _loc2_.x += skill3Offset[0];
         _loc2_.y += skill3Offset[1];
         var _loc1_:SkillEntity = addSKillEntity("effect3_1",_skillConfigVo3,_loc2_,true,this.userVo.campId);
         _effect3_1s.push(_loc1_);
      }
      
      override protected function skill2() : void
      {
         super.skill2();
         _seekTarget = getPlayer();
         this._seekTime = skill2SeekTime;
         this.body.gravMass = 0;
         this._seekDelay = skill2DelaySeekTime;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _skillConfigVo3 = skillConfigVo;
         removeEffect31();
         _effect3_1Frame = 7;
         _effect3_1Total = 10;
         _effect3_1Time = skill3Time;
      }
      
      private function removeEffect31() : void
      {
         var _loc2_:int = 0;
         var _loc1_:SkillEntity = null;
         _loc2_ = 0;
         while(_loc2_ < _effect3_1s.length)
         {
            _loc1_ = _effect3_1s[_loc2_];
            if(_loc1_)
            {
               _loc1_.destory();
            }
            _loc2_++;
         }
         _effect3_1s.length = 0;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         if(isNaN(skill4DelayTimeMax))
         {
            skill4DelayTimeMax = 30;
         }
         skill4DelayTime = skill4DelayTimeMax;
      }
      
      override public function toDie() : void
      {
         var _loc1_:* = null;
         if(_effect3_1s)
         {
            removeEffect31();
         }
         if(e4105 && !e4105.isDie)
         {
            e4105.goToDieNoKillBySelf();
         }
         die();
         clearShoot();
         clear();
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
         onDie();
         isDead = true;
         _deadTime = 3000;
      }
      
      override public function getMoveType() : int
      {
         if(_seekTime > 0)
         {
            return 2;
         }
         return RoleConfigVO(_manConfigVo).getMoveType();
      }
      
      private function clear() : void
      {
         BattleModelManager.getIns().removeHated(this.userVo);
         BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
         BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(currentActionState == 100)
         {
            destory();
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
         if(param1.id == this.protectSkillConfigVo.id)
         {
            removeai();
            isSkill4 = true;
            toAttack(74);
         }
      }
      
      private function removeai() : void
      {
         if(_AI)
         {
            _AI.destroyByStop();
         }
         clearStiff();
         toIdle();
         isReadyCanAI = false;
         isCloseAI = true;
      }
      
      private function resumeai() : void
      {
         toResumeAI();
         this.isCloseAI = false;
      }
      
      override protected function idle() : void
      {
         if(isDead)
         {
            isDead;
            destory();
            return;
         }
         super.idle();
      }
      
      override protected function updateAnimation(param1:int = 30) : void
      {
         if(isDead)
         {
            return;
         }
         super.updateAnimation(param1);
      }
   }
}

