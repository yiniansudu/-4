package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import dragonBones.events.FrameEvent;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.BuffVO;
   import models.vo.SkillConfigVO;
   import models.vo.UserVO;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4107 extends MonsterEntity
   {
      
      private var bvo:BuffVO;
      
      private var skill1BuffId:int;
      
      private var buffIds:Array;
      
      private var isattack1:Boolean;
      
      private var attack3HideTime:int;
      
      private var temp_attack3HideTime:int;
      
      private var _son1:E4107;
      
      private var _son1_pos:Vec2 = new Vec2();
      
      private var isSkill5:Boolean;
      
      private var otherMid:int;
      
      private var bossId:int;
      
      private var bossUserVo:UserVO;
      
      private var roleDmgRatio:Number = 1;
      
      private var horseRatio:Number = 1;
      
      private var birthAddBuffId:Number;
      
      private var boss:Entity;
      
      public function E4107()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.attack3HideTime = 7000;
         if(this.userVo.configVo.param2)
         {
            this.bossId = this.userVo.configVo.param2.bossId;
            this.otherMid = this.userVo.configVo.param2.otherMid;
            this.buffIds = this.userVo.configVo.param2.buffIds;
            this.skill1BuffId = this.userVo.configVo.param2.skill1.buffId;
            this.attack3HideTime = this.userVo.configVo.param2.attack3.hideTime;
            this.roleDmgRatio = this.userVo.configVo.param2.passive.roleDmgRatio;
            this.horseRatio = this.userVo.configVo.param2.passive.horseRatio;
            this.birthAddBuffId = this.userVo.configVo.param2.passive.buffId;
         }
         if(this.buffIds)
         {
            BuffModelManager.getIns().createBuff(buffIds,null,1,this.userVo);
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
      
      override protected function skill1() : void
      {
         super.skill1();
         if(skill1BuffId > 0)
         {
            BuffModelManager.getIns().createBuff([this.skill1BuffId],[],1,this.userVo);
            bvo = BuffModelManager.getIns().getManBuffById(this.userVo.entitieId,this.skill1BuffId);
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:Entity = null;
         if(this.bossId > 0 && !bossUserVo)
         {
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityChar(bossId);
            if(_loc2_)
            {
               boss = _loc2_;
               bossUserVo = _loc2_.userVo;
               if(this._isHide == false)
               {
                  this.userVo.shareUvo = bossUserVo;
               }
            }
         }
         if(!_son1 && this.otherMid > 0)
         {
            _son1 = BattleModelManager.getIns().getPlayerByEntityChar(otherMid) as E4107;
         }
         super.advanceTime(param1);
         if(isattack1 && currentActionState != 41)
         {
            isReadyCanAI = true;
            isCloseAI = false;
            isattack1 = false;
         }
         if(currentActionState == 71)
         {
            checkHuDun(param1);
         }
         if(isSkill5 && currentActionState != 75)
         {
            toResumeAI();
            this.isCloseAI = false;
            isSkill5 = false;
         }
         if(this.temp_attack3HideTime > 0)
         {
            this.temp_attack3HideTime -= param1;
            if(this.temp_attack3HideTime <= 0)
            {
               if(_son1 && _son1.currentActionState == 1)
               {
                  this.userVo.setHP(this.bossUserVo.hp);
                  this.toShow(_son1.body.position);
                  this._son1.toHide();
               }
               else if(_son1 && _son1.currentActionState != 1)
               {
                  this.temp_attack3HideTime = 33;
               }
            }
         }
         if(this.bossUserVo)
         {
            if(bossUserVo.isDie)
            {
               if(this._isHide == false)
               {
                  boss.position = this.position.clone();
                  if(boss.body)
                  {
                     boss.body.position.setxy(this.position.x,this.position.y);
                  }
               }
               this.goToDieNoKillBySelf();
            }
         }
      }
      
      private function checkHuDun(param1:Number) : void
      {
         if(bvo && bvo.deleted)
         {
            bvo = null;
            if(_AI)
            {
               _AI.destroyByStop();
            }
            clearStiff();
            toIdle();
            isReadyCanAI = false;
            isCloseAI = true;
            toAttack(41);
            isattack1 = true;
         }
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
            toPauseAI();
            isCloseAI = true;
            toAttack(75);
            isSkill5 = true;
         }
      }
      
      override protected function onFrameEvent(param1:FrameEvent) : void
      {
         super.onFrameEvent(param1);
         if(param1.frameLabel == "toHide")
         {
            this.toHide();
            this.temp_attack3HideTime = this.attack3HideTime;
            if(this._son1 && _son1.body)
            {
               this._son1.userVo.setHP(this.bossUserVo.hp);
               this._son1.toShow(this.body.position);
            }
         }
         if(param1.frameLabel == "toSummonMonster")
         {
         }
      }
      
      protected function toHide() : void
      {
         toPauseAI();
         this.display.visible = false;
         this._isHide = true;
         this.Enabled = false;
         this.isCloseAI = true;
         this.userVo.shareUvo = null;
      }
      
      public function toShow(param1:Vec2) : void
      {
         if(this.isDie)
         {
            return;
         }
         this.isReadyCanAI = true;
         this.isCloseAI = false;
         this.active = true;
         this.Enabled = true;
         this._isHide = false;
         if(param1 && this.body)
         {
            this.body.position = param1;
         }
         this.userVo.shareUvo = bossUserVo;
      }
   }
}

