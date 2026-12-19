package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.tile.utils.TMXLayer;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import com.greensock.TweenMax;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BehaviorManager;
   import models.managers.BuffModelManager;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.container.map.Map;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4105 extends MonsterEntity
   {
      
      private var _seekTarget:PlayerEntity;
      
      private var _seekTime:Number;
      
      private var skill2SeekTime:Number;
      
      private var skill2SeekOffset:Array;
      
      private var skill2StayTime:Number;
      
      private var _stayTime:Number;
      
      private var skill3_lockPos:Array;
      
      private var noCatchMids:Array;
      
      private var _attackedMans:Object = {};
      
      private var e4104:E4104;
      
      private var _seekDelay:Number;
      
      private var skill2DelaySeekTime:Number;
      
      private var _summonFrame:int;
      
      private var skill4DelayTime:Number;
      
      private var isSkill4:Boolean;
      
      private var isSkill2:Boolean;
      
      private var skill4DelayTimeMax:Number;
      
      private var skill2SeekSpeed:Number;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var isDead:Boolean;
      
      private var isAttack3:Boolean;
      
      private var _deadTime:int;
      
      public function E4105()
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
               this.skill3_lockPos = this.userVo.configVo.param2.skill3.lockPos;
               this.noCatchMids = this.userVo.configVo.param2.skill3.noCatchMids;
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
               this.body.velocity.setxy(_loc2_,0);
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
         updateSkill3();
         if(!e4104)
         {
            e4104 = BattleModelManager.getIns().getPlayerByEntityChar(4104) as E4104;
         }
         if(skill4DelayTime > 0)
         {
            skill4DelayTime -= param1;
            if(skill4DelayTime <= 0)
            {
               if(e4104)
               {
                  _loc4_ = e4104.position.clone();
                  if(e4104.currentActionState == 1)
                  {
                     _loc6_ = this.position.clone();
                  }
               }
               if(_loc4_ && body)
               {
                  body.position.x = _loc4_.x;
               }
               if(_loc6_ && e4104.body)
               {
                  e4104.body.position.x = _loc6_.x;
               }
            }
         }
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
         if(isAttack3 && currentActionState != 43)
         {
            resumeai();
            isAttack3 = false;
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
      
      override protected function skill2() : void
      {
         super.skill2();
         _seekTarget = getPlayer();
         this._seekTime = skill2SeekTime;
         this._seekDelay = skill2DelaySeekTime;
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
      
      private function updateSkill3() : void
      {
         var _loc1_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:Array = null;
         var _loc5_:Boolean = false;
         var _loc3_:PlayerEntity = null;
         var _loc4_:Number = NaN;
         _loc3_ = null;
         _loc5_ = false;
         _loc3_ = null;
         if(currentActionState == 73)
         {
            _loc1_ = this.getAnimationCurrentFrame();
            if(_loc1_ > 12)
            {
               _loc7_ = 0;
               _loc6_ = 0;
               _loc9_ = 0;
               while(_loc9_ < this.skill3_lockPos.length)
               {
                  _loc2_ = this.skill3_lockPos[_loc9_];
                  if(_loc2_[0] == _loc1_)
                  {
                     _loc7_ = int(_loc2_[1]);
                     _loc6_ = int(_loc2_[2]);
                  }
                  _loc9_++;
               }
               _loc5_ = false;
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
                     _loc3_.body.position.setxy(_loc4_,_loc6_ + this.position.y);
                  }
                  _loc5_ = true;
               }
               if(_loc5_)
               {
                  removeai();
                  isAttack3 = true;
                  toIdle();
                  toAttack(43);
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
            _loc5_ = false;
            for each(_loc8_ in this._attackedMans)
            {
               _loc3_ = _loc8_.man;
               resetHurtman(_loc3_);
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _attackedMans = {};
            }
         }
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
         else if(currentActionState == 100)
         {
            destory();
            return;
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
            if(currentActionState == 73)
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
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(this.dieSkillConfigVo && param1.id == this.dieSkillConfigVo.id)
         {
            _summonFrame = 75;
            GameFrame.juggler.delayCall(checkZhaoHuan2,2475,param1);
            GameFrame.juggler.delayCall(showBg,2475);
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      private function checkZhaoHuan2(param1:SkillConfigVO) : void
      {
         if(deleted)
         {
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      private function showBg() : void
      {
         if(deleted)
         {
            return;
         }
         var _loc1_:TMXLayer = getBgByName("bg11");
         if(_loc1_)
         {
            _loc1_.visible = true;
            _loc1_.alpha = 0;
            TweenMax.to(_loc1_,0.6,{"alpha":1});
         }
         _loc1_ = getBgByName("front11 ");
         if(_loc1_)
         {
            _loc1_.alpha = 0;
            _loc1_.visible = true;
            TweenMax.to(_loc1_,0.6,{"alpha":1});
         }
         GameFrame.juggler.delayCall(hideBg,1000);
      }
      
      private function hideBg() : void
      {
         var _loc1_:TMXLayer = getBgByName("bg11");
         _loc1_ = getBgByName("bg10 ");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
         _loc1_ = getBgByName("front10 ");
         if(_loc1_)
         {
            _loc1_.visible = false;
         }
      }
      
      override public function toDie() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         if(e4104)
         {
            _loc1_ = e4104.position.clone();
         }
         body.position = new Vec2(_loc1_.x,_loc1_.y);
         if(e4104 && !e4104.isDie)
         {
            e4104.goToDieNoKillBySelf();
         }
         die();
         clearShoot();
         clear();
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
         onDie();
         isDead = true;
         _deadTime = 3000;
      }
      
      private function clear() : void
      {
         BattleModelManager.getIns().removeHated(this.userVo);
         BehaviorManager.getIns().removeAIByEntity(this.userVo.entitieId);
         BuffModelManager.getIns().removeEntityBuffs(this.userVo.entitieId);
         BattleModelManager.getIns().removeEntityByUid(this.Id,false);
      }
      
      public function getBgByName(param1:String) : TMXLayer
      {
         var _loc2_:TMXLayer = null;
         var _loc4_:int = 0;
         var _loc3_:Map = BattleMap.Ins.map;
         if(!_loc3_)
         {
            return null;
         }
         if(!_loc3_.layers)
         {
            return null;
         }
         _loc4_ = 0;
         while(_loc4_ < _loc3_.layers.length)
         {
            _loc2_ = _loc3_.layers[_loc4_];
            if(_loc2_ && _loc2_.name == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         return null;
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

