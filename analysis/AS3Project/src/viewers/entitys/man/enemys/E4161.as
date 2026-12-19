package viewers.entitys.man.enemys
{
   import com.game.engine.ai.behaviors.interfaceclass.INode;
   import com.game.engine.battle.interfaces.ICollide;
   import com.game.engine.utils.SimpleTextLog;
   import com.game.utils.Vector2D;
   import models.constants.GroupType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.skills.SkillMove;
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   import viewers.entitys.man.SkillEntity;
   
   public class E4161 extends MonsterEntity
   {
      
      private var skill1cfg:Object;
      
      private var skill2cfg:Object;
      
      private var skill3cfg:Object;
      
      private var skill4cfg:Object;
      
      private var skill5cfg:Object;
      
      private var skill1Time:int;
      
      private var isAttack4:Boolean;
      
      private var skill4Time:int;
      
      private var skill5Time:int;
      
      private var _totalDamage:int;
      
      private var noCatchMids:Array;
      
      private var _attackedMans:Object = {};
      
      private var skill3_targetOffset:Array;
      
      private var skill3_targetMoveTime:int;
      
      private var skill3Time:int;
      
      private var _startMoveMan:Boolean;
      
      private var isSkill51:Boolean;
      
      private var attack1cfg:Object;
      
      public function E4161()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.skill3_targetOffset = [0,0];
         this.skill3_targetMoveTime = 1000;
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.attack1cfg = this.userVo.configVo.param2.attack1;
               this.skill1cfg = this.userVo.configVo.param2.skill1;
               this.skill2cfg = this.userVo.configVo.param2.skill2;
               this.skill3cfg = this.userVo.configVo.param2.skill3;
               this.skill4cfg = this.userVo.configVo.param2.skill4;
               this.skill5cfg = this.userVo.configVo.param2.skill5;
            }
         }
         catch(error:Error)
         {
         }
         this.noCatchMids = [];
         if(!attack1cfg)
         {
            attack1cfg = {"checkHpPercent":1};
         }
         if(!this.skill1cfg)
         {
            this.skill1cfg = {
               "startTime":1000,
               "skillLink":"effect1_3",
               "checkHpPercent":1
            };
         }
         if(!this.skill2cfg)
         {
            this.skill2cfg = {"checkHpPercent":1};
         }
         if(!this.skill3cfg)
         {
            this.skill3cfg = {
               "startTime":1000,
               "targetMoveTime":100,
               "targetOffset":[80,-20]
            };
         }
         if(!this.skill4cfg)
         {
            this.skill4cfg = {
               "startTime":1000,
               "skillLink":"effect1_4",
               "checkHpPercent":1
            };
         }
         if(!this.skill5cfg)
         {
            this.skill5cfg = {
               "startTime":1000,
               "damge":10000,
               "buff1s":[5012701]
            };
         }
         this.skill3_targetOffset = skill3cfg.targetOffset;
         this.skill3_targetMoveTime = skill3cfg.targetMoveTime;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc6_:Number = NaN;
         _loc6_ = NaN;
         var _loc8_:Object = null;
         var _loc4_:PlayerEntity = null;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(skill1Time > 0)
         {
            skill1Time -= param1;
            if(skill1Time <= 0)
            {
               _loc6_ = this.userVo.hp / this.userVo.allhpMax;
               if(_loc6_ <= this.skill1cfg.checkHpPercent)
               {
                  toskill1_1();
               }
            }
         }
         if(skill4Time > 0)
         {
            skill4Time -= param1;
            if(skill4Time <= 0)
            {
               _loc6_ = this.userVo.hp / this.userVo.allhpMax;
               if(_loc6_ <= this.skill4cfg.checkHpPercent)
               {
                  toskill4_1();
               }
            }
         }
         if(skill5Time > 0)
         {
            skill5Time -= param1;
         }
         if(isAttack4 && currentActionState != 44)
         {
            isAttack4 = false;
            resumeai();
            toIdle();
         }
         if(skill3Time > 0)
         {
            skill3Time -= param1;
            if(skill3Time <= 0)
            {
               _startMoveMan = true;
            }
         }
         if(_startMoveMan)
         {
            for(var _loc9_ in this._attackedMans)
            {
               _loc8_ = this._attackedMans[_loc9_];
               _loc4_ = _loc8_.man;
               _loc5_ = int(_loc8_.pos[0]);
               _loc7_ = int(_loc8_.pos[1]);
               _loc8_.currTime -= param1;
               if(_loc8_.currTime > 0)
               {
                  if(_loc4_.body)
                  {
                     _loc3_ = _loc5_ - _loc4_.position.x;
                     _loc2_ = _loc7_ - _loc4_.position.y;
                     _loc3_ *= param1 / _loc8_.time;
                     _loc2_ *= param1 / _loc8_.time;
                     _loc5_ = _loc4_.body.position.x + _loc3_;
                     _loc7_ = _loc4_.body.position.y + _loc2_;
                     _loc4_.body.position.setxy(_loc5_,_loc7_);
                  }
               }
               else
               {
                  delete this._attackedMans[_loc9_];
                  resetHurtman(_loc4_);
               }
            }
         }
         if(isSkill51 && currentActionState != 751)
         {
            isSkill51 = false;
            this.userVo.canNotAddBuff = false;
            this.userVo.noAddBuff = false;
            this.userVo.isWuDi = false;
            resumeai();
            toIdle();
         }
      }
      
      private function resumeai() : void
      {
         toResumeAI();
         this.isCloseAI = false;
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         super.handAnyCollided(param1,param2);
         if(param1.group == "wall" || param1.group == GroupType.WALL2)
         {
            if(currentActionState == 72)
            {
               _loc4_ = 0;
               while(_loc4_ < this.skillControls.length)
               {
                  if(this.skillControls[_loc4_] is SkillMove)
                  {
                     this.skillControls[_loc4_].flagDel();
                  }
                  _loc4_++;
               }
               toIdle();
               _loc3_ = this.userVo.hp / this.userVo.allhpMax;
               if(_loc3_ <= this.skill2cfg.checkHpPercent)
               {
                  toPauseAI();
                  isCloseAI = true;
                  toAttack(44);
                  isAttack4 = true;
               }
            }
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override public function gotoAttack(param1:int, param2:INode) : void
      {
         var _loc3_:Number = NaN;
         if(isDie)
         {
            return;
         }
         if(param1 == 41)
         {
            _loc3_ = this.userVo.hp / this.userVo.allhpMax;
            if(_loc3_ <= this.attack1cfg.checkHpPercent)
            {
               param1 = 43;
            }
         }
         super.gotoAttack(param1,param2);
      }
      
      override protected function skill1() : void
      {
         super.skill1();
         this.skill1Time = this.skill1cfg.startTime;
      }
      
      override protected function skill2() : void
      {
         super.skill2();
      }
      
      override protected function skill3() : void
      {
         super.skill3();
         _startMoveMan = false;
         skill3Time = this.skill3cfg.startTime;
      }
      
      override protected function skill4() : void
      {
         super.skill4();
         this.skill4Time = this.skill4cfg.startTime;
      }
      
      override protected function skill5() : void
      {
         super.skill5();
         this._totalDamage = 0;
         this.skill5Time = this.skill5cfg.startTime;
      }
      
      private function toskill1_1() : void
      {
         var _loc1_:* = null;
         var _loc5_:int = 0;
         var _loc2_:SkillEntity = null;
         if(getSkillConfigVo(71).subs.length < 1)
         {
            SimpleTextLog.getIns().log2("找不到子技能");
            return;
         }
         var _loc4_:SkillConfigVO = getSkillConfigVo(71).subs[0];
         var _loc6_:Vector2D = this.position.clone();
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2Att();
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc5_] as SkillEntity;
            if(_loc2_ && _loc2_.effName == this.skill1cfg.skillLink && _loc2_.userVo == this.userVo)
            {
               _loc6_.setXY(_loc2_.position.x,_loc2_.position.y);
               break;
            }
            _loc5_++;
         }
         releaseSkc(_loc4_,true,_loc6_);
      }
      
      private function toskill4_1() : void
      {
         var _loc1_:* = null;
         var _loc6_:int = 0;
         var _loc2_:SkillEntity = null;
         var _loc5_:Vector2D = null;
         if(getSkillConfigVo(74).subs.length < 1)
         {
            SimpleTextLog.getIns().log2("找不到子技能");
            return;
         }
         var _loc4_:SkillConfigVO = getSkillConfigVo(74).subs[0];
         var _loc3_:Vector.<ICollide> = BattleModelManager.getIns().getCamp2Att();
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc6_] as SkillEntity;
            if(_loc2_ && _loc2_.effName == this.skill4cfg.skillLink && _loc2_.userVo == this.userVo)
            {
               _loc5_ = this.position.clone();
               _loc5_.setXY(_loc2_.position.x,_loc2_.position.y);
               _loc2_.destory();
               releaseSkc(_loc4_,true,_loc5_);
            }
            _loc6_++;
         }
      }
      
      override public function getIsBaTi() : Boolean
      {
         if(isSkill51)
         {
            return true;
         }
         return super.getIsBaTi();
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         var _loc3_:RoleEntity = null;
         super.onHurtCalDamageAfter(param1,param2);
         if(currentActionState == 75 && skill5Time <= 0)
         {
            _totalDamage += param1;
            if(_totalDamage >= skill5cfg.damage)
            {
               _loc3_ = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as RoleEntity;
               if(_loc3_)
               {
                  BuffModelManager.getIns().createBuff(this.skill5cfg.buff1s,null,1,_attackUserVo);
               }
               this.userVo.canNotAddBuff = true;
               this.userVo.noAddBuff = true;
               this.userVo.isWuDi = true;
               toPauseAI();
               isCloseAI = true;
               toSkill(751);
               isSkill51 = true;
            }
         }
         return param1;
      }
      
      override public function getIsAttacking() : Boolean
      {
         if(_actionState == 751)
         {
            return true;
         }
         return super.getIsAttacking();
      }
      
      override public function get skillConfigVo() : SkillConfigVO
      {
         var _loc1_:uint = uint(_actionState);
         if(_actionState == 751)
         {
            _loc1_ = 75;
            return getSkillConfigVo(_loc1_).subs[0];
         }
         return super.skillConfigVo;
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         var _loc4_:Array = null;
         super.attacked2(param1,param2,param3);
         if(param1 && param1.manConfigVo && this.noCatchMids && this.noCatchMids.indexOf(param1.manConfigVo.id) > -1)
         {
            return;
         }
         if(!param3 || !param3.assetLink)
         {
            return;
         }
         if(param3.assetLink[0] != "effect3_1")
         {
            return;
         }
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
         {
            _loc4_ = [this.position.x + this.direction * this.skill3_targetOffset[0],this.position.y];
            if(_loc4_[0] < 100)
            {
               _loc4_[0] = 100;
            }
            else if(_loc4_[0] > this.screenRange.x + this.screenRange.width - 100)
            {
               _loc4_[0] = this.screenRange.x + this.screenRange.width - 100;
            }
            this._attackedMans[param1.entitieId] = {
               "man":param1,
               "currTime":1000,
               "time":1000,
               "pos":_loc4_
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
   }
}

