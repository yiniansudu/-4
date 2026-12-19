package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.UserVO;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E4171 extends MonsterEntity
   {
      
      private var _isdieSkill:Boolean;
      
      private var _lifeTime:int;
      
      private var xdTime:int;
      
      private var _friend:Object = {};
      
      private var buffIds:Array;
      
      private var _hasdead:Boolean;
      
      private var campBuffId:int;
      
      public function E4171()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         var _loc1_:Number = NaN;
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
            buffIds = this.userVo.configVo.param2.buffIds;
            campBuffId = this.userVo.configVo.param2.campBuffId || 0;
         }
         else
         {
            this.setLifeTime(10000);
         }
         xdTime = 1;
         var _loc2_:* = this.userVo.father;
         if(_loc2_ && _loc2_.type == "skill")
         {
            _loc2_ = _loc2_.parent || _loc2_;
         }
         if(_loc2_)
         {
            _loc1_ = Number(this.userVo.configVo.param2.A || 0.3);
            this.userVo.hp = _loc2_.hpMax * _loc1_;
            this.userVo.hpMax = this.userVo.hp;
            this.userVo.atk = _loc2_.atk;
            this.userVo.hit = _loc2_.hit;
            this.userVo.critical = _loc2_.critical;
            this.userVo.toughness = _loc2_.toughness;
            this.userVo.lucky = _loc2_.lucky;
            this.userVo.guardian = _loc2_.guardian;
            this.userVo.magRes = _loc2_.magRes;
            this.userVo.reduceMagDef = _loc2_.reduceMagDef;
            this.userVo.protectedData.build(this.userVo.cloneToObject());
            this.userVo.isLuoHan_ChenShi = _loc2_.isLuoHan_ChenShi;
            this.userVo.oldAtk = this.userVo.atk;
         }
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         super.onAnimationPlayComplete();
         if(_isdieSkill)
         {
            __sss();
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(xdTime > 0)
         {
            xdTime -= param1;
            if(xdTime <= 0)
            {
               checkPlayerHasXd();
               xdTime += 2222;
            }
         }
         super.advanceTime(param1);
      }
      
      private function checkPlayerHasXd() : void
      {
         BuffModelManager.getIns().createBuff(this.buffIds,null,1,this.userVo,this.userVo);
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
      }
      
      override public function toDie() : void
      {
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:RoleEntity = null;
         if(!_isdieSkill)
         {
            if(campBuffId > 0)
            {
               _loc1_ = BattleModelManager.getIns().getManNoCamp(this.userVo.campId);
               _loc3_ = 0;
               while(_loc3_ < _loc1_.length)
               {
                  _loc2_ = _loc1_[_loc3_];
                  if(_loc2_ && _loc2_.userVo)
                  {
                     BuffModelManager.getIns().createBuff([this.campBuffId],null,1,_loc2_.userVo,this.userVo);
                  }
                  _loc3_++;
               }
            }
         }
         _isdieSkill = true;
         this.idle();
         this.toSkill(101);
         GameFrame.juggler.delayCall(__sss,462);
      }
      
      private function __sss() : void
      {
         if(_isdieSkill && !_hasdead)
         {
            super.toDie();
            if(this.display)
            {
               this.display.visible = false;
            }
            _hasdead = true;
         }
      }
      
      override protected function onDieAfterVel() : void
      {
      }
      
      override public function toAttack(param1:int) : void
      {
         if(deleted || isDie)
         {
            return;
         }
         if(this.getChengMoCanNotRelease(param1))
         {
            return;
         }
         super.toAttack(param1);
      }
      
      public function startToDie() : void
      {
      }
   }
}

