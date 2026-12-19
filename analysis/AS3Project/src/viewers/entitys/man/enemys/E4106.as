package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.constants.ManType;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4106 extends MonsterEntity
   {
      
      private var _seekTarget:PlayerEntity;
      
      private var _seekTime:Number;
      
      private var skill2SeekTime:Number;
      
      private var skill2SeekOffset:Array;
      
      private var skill2StayTime:Number;
      
      private var _stayTime:Number;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var skill3_lockPos:Array;
      
      private var noCatchMids:Array;
      
      private var _attackedMans:Object = {};
      
      private var skill4_buffId:int;
      
      private var isSkill4:Boolean;
      
      private var isSkill2:Boolean;
      
      private var skill2SeekSpeed:Number;
      
      public function E4106()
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
               this.skill2SeekTime = this.userVo.configVo.param2.skill2.seekTime;
               this.skill2StayTime = this.userVo.configVo.param2.skill2.stayTime;
               this.skill2SeekOffset = this.userVo.configVo.param2.skill2.offset;
               this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
               this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
               this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
               this.skill3_lockPos = this.userVo.configVo.param2.skill3.lockPos;
               this.noCatchMids = this.userVo.configVo.param2.skill3.noCatchMids;
               this.skill4_buffId = this.userVo.configVo.param2.skill3.buffId;
            }
         }
         catch(error:Error)
         {
            SimpleTextLog.getIns().log2(error.message);
         }
         if(isNaN(skill2SeekTime))
         {
            skill2SeekTime = 3000;
            skill2StayTime = 500;
            skill2SeekOffset = [0,0];
         }
         if(isNaN(this.skill2SeekSpeed))
         {
            this.skill2SeekSpeed = this.skill2SeekSpeed;
         }
         if(skill4_buffId == 0)
         {
            skill4_buffId = 9902401;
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
      
      override protected function skill2() : void
      {
         super.skill2();
         _seekTarget = getPlayer();
         this._seekTime = skill2SeekTime;
         isReadyCanAI = false;
         isCloseAI = true;
      }
      
      override protected function skill3() : void
      {
         super.skill3();
      }
      
      override protected function skill4() : void
      {
         super.skill4();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:Vector2D = null;
         var _loc6_:Number = NaN;
         var _loc5_:Vector2D = null;
         var _loc4_:Number = NaN;
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         _loc7_ = null;
         _loc5_ = null;
         super.advanceTime(param1);
         if(isDie || deleted || !body)
         {
            return;
         }
         if(_seekTime > 0)
         {
            _seekTime -= param1;
            if(_seekTarget)
            {
               _loc7_ = _seekTarget.position.clone();
               _loc7_.x = _loc7_.x + this.direction * skill2SeekOffset[0];
               _loc7_.y += skill2SeekOffset[1];
               _loc6_ = this.userVo.walkSpeed;
               _loc5_ = _loc7_.subtract(this.position);
               _loc4_ = _loc5_.length / _loc6_;
               _loc4_ = Math.min(1,_loc4_);
               _loc2_ = _loc6_ * Math.cos(_loc5_.angle) * _loc4_;
               _loc3_ = _loc6_ * Math.sin(_loc5_.angle) * _loc4_;
               if(_loc4_ == 1)
               {
                  this.updateDirection(_loc5_.x > 0 ? 1 : -1);
               }
               this.body.velocity.setxy(_loc2_,_loc3_);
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
               if(_seekTarget)
               {
                  _loc7_ = _seekTarget.position.clone();
                  _loc7_.x = _loc7_.x + this.direction * skill2SeekOffset[0];
                  _loc7_.y += skill2SeekOffset[1];
                  _loc5_ = _loc7_.subtract(this.position);
                  if(_loc5_.x < 0)
                  {
                     setDirection(-1);
                  }
                  else
                  {
                     setDirection(1);
                  }
               }
               toAttack(42);
               resumeai();
            }
         }
         updateSkill3();
         if(isSkill4 && currentActionState != 74)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill4 = false;
         }
         if(isSkill2 && currentActionState != 42)
         {
            resumeai();
            isSkill2 = false;
         }
      }
      
      private function updateSkill3() : void
      {
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:PlayerEntity = null;
         var _loc4_:Number = NaN;
         _loc3_ = null;
         var _loc6_:Boolean = false;
         _loc3_ = null;
         if(currentActionState == 73)
         {
            _loc1_ = this.getAnimationCurrentFrame();
            if(_loc1_ >= 41 && _loc1_ < 71)
            {
               _loc7_ = 0;
               _loc5_ = 0;
               _loc9_ = 0;
               while(_loc9_ < this.skill3_lockPos.length)
               {
                  _loc2_ = this.skill3_lockPos[_loc9_];
                  if(_loc2_[0] == _loc1_)
                  {
                     _loc7_ = int(_loc2_[1]);
                     _loc5_ = int(_loc2_[2]);
                  }
                  _loc9_++;
               }
               for each(var _loc8_:Object in this._attackedMans)
               {
                  _loc3_ = _loc8_.man;
                  if(_loc3_.body)
                  {
                     _loc4_ = _loc7_ * this.direction + this.position.x;
                     if(_loc4_ < 100)
                     {
                        _loc4_ = 100;
                     }
                     else if(_loc4_ > this.screenRange.x + this.screenRange.width - 100)
                     {
                        _loc4_ = this.screenRange.x + this.screenRange.width - 100;
                     }
                     _loc3_.body.position.setxy(_loc4_,_loc5_ + this.position.y);
                  }
               }
            }
            else
            {
               for each(_loc8_ in this._attackedMans)
               {
                  _loc3_ = _loc8_.man;
                  resetHurtman(_loc3_);
               }
               _attackedMans = {};
            }
         }
         else
         {
            _loc6_ = false;
            for each(_loc8_ in this._attackedMans)
            {
               _loc3_ = _loc8_.man;
               resetHurtman(_loc3_);
               _loc6_ = true;
            }
            if(_loc6_)
            {
               _attackedMans = {};
            }
         }
      }
      
      protected function onSeekBySpeed(param1:Number, param2:Number) : void
      {
         this.setVelocity(param1,param2,false);
      }
      
      override protected function canUpdateKeyVelocity() : Boolean
      {
         if(_seekTime > 0)
         {
            return true;
         }
         return super.canUpdateKeyVelocity();
      }
      
      override protected function getonKeyDirNoDirect() : Boolean
      {
         return false;
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         var _loc1_:PlayerEntity = null;
         if(currentActionState == 73)
         {
            for each(var _loc2_:Object in this._attackedMans)
            {
               _loc1_ = _loc2_.man;
               resetHurtman(_loc1_);
            }
            _attackedMans = {};
         }
         super.onAnimationPlayComplete();
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(param1 && param1.manConfigVo && this.noCatchMids && this.noCatchMids.indexOf(param1.manConfigVo.id) > -1)
         {
            return;
         }
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
         {
            if(currentActionState == 73 && _nowAnimation.currentFrame >= 41 && _nowAnimation.currentFrame < 71)
            {
               this._attackedMans[param1.entitieId] = {
                  "man":param1,
                  "addBuffTime":0
               };
               if(param1.AI)
               {
                  param1.AI.destroyByStop();
               }
               param1.clearStiff();
               param1.toIdle();
               param1.isReadyCanAI = false;
               param1.setYun(true);
            }
         }
      }
      
      private function resetHurtmanVel(param1:PlayerEntity) : void
      {
         param1.additionalOtherVelocity.setxy(0,0);
      }
      
      private function resetHurtman(param1:PlayerEntity) : void
      {
         resetHurtmanVel(param1);
         param1.setYun(false);
         param1.setInDu(false);
         param1.isReadyCanAI = true;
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
   }
}

