package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.vo.RoleConfigVO;
   import models.vo.SkillConfigVO;
   import modules.ApplicationFacade;
   import modules.utils.buff.BuffIcon;
   import viewers.container.uis.BossBleedContainerMediator;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.RoleEntity;
   
   public class E4144 extends MonsterEntity
   {
      
      private var powerBuffs:Array;
      
      private var powerMax:int;
      
      private var powerNextCd:Number;
      
      private var powerCd:int;
      
      private var _currPower:int;
      
      private var _addPowerCd:Number;
      
      private var _addPowerNextCd:int;
      
      private var skill5_subTime:int;
      
      private var temp_skill5_subTime:int;
      
      private var _skill2:Object = {};
      
      private var buffIds:Array;
      
      private var isSkill5:Boolean;
      
      public function E4144()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         powerBuffs = [];
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.powerBuffs = this.userVo.configVo.param2.powerBuffs;
               this.powerMax = this.userVo.configVo.param2.powerMax;
               this.powerNextCd = this.userVo.configVo.param2.powerNextCd;
               this.powerCd = this.userVo.configVo.param2.powerCd;
               this.skill5_subTime = this.userVo.configVo.param2.skill5.subSkillTime;
            }
         }
         catch(error:Error)
         {
            powerNextCd = 10000;
            powerCd = 3000;
            powerMax = 3;
            skill5_subTime = 1000;
            this.powerBuffs = [];
         }
         try
         {
            this.buffIds = this.userVo.configVo.param2.skill2.buffIds;
         }
         catch(error:Error)
         {
         }
         if(!this.buffIds)
         {
            this.buffIds = [9903301];
         }
         this._currPower = 0;
         this._addPowerCd = 0;
         GameFrame.juggler.delayCall(addBuff1,33);
      }
      
      private function addBuff1() : void
      {
         BuffModelManager.getIns().createBuff(this.buffIds,null,1,this.userVo);
      }
      
      override protected function onNormalTextureReady() : void
      {
         super.onNormalTextureReady();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(temp_skill5_subTime > 0)
         {
            temp_skill5_subTime -= param1;
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 75)
         {
            this._addPowerCd = GameFrame.time;
            _currPower = 3;
            checkPower();
            _skill2 = {};
            temp_skill5_subTime = this.skill5_subTime;
         }
      }
      
      private function releaseSkill5sub() : void
      {
         var _loc1_:RoleEntity = null;
         if(_attackUserVo)
         {
            _loc1_ = BattleModelManager.getIns().getPlayerByEntityId(_attackUserVo.entitieId) as RoleEntity;
         }
         if(!_loc1_)
         {
            return;
         }
         if(_skill2[_loc1_.Id])
         {
            return;
         }
         _skill2[_loc1_.Id] = 1;
         var _loc3_:Vector2D = _loc1_.position.clone();
         if(_loc1_ && RoleConfigVO(_loc1_.manConfigVo).locateCenter)
         {
            _loc3_.x += _loc1_.direction * RoleConfigVO(_loc1_.manConfigVo).locateCenter.x;
            _loc3_.y += RoleConfigVO(_loc1_.manConfigVo).locateCenter.y;
         }
         var _loc2_:SkillConfigVO = _skillConfigVo5.subs[0];
         if(!_loc2_)
         {
            return;
         }
         releaseSkc(_loc2_,true,_loc3_);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(temp_skill5_subTime > 0)
         {
            releaseSkill5sub();
         }
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(!param1 || !param1.manConfigVo)
         {
            return;
         }
         if(!param3)
         {
            return;
         }
         if(GameFrame.time - _addPowerNextCd < 0)
         {
            return;
         }
         if(GameFrame.time - _addPowerCd < this.powerCd && _addPowerCd > 0)
         {
            return;
         }
         _currPower = _currPower + 1;
         _addPowerCd = GameFrame.time;
         showBuffIconNum(_currPower + "");
         checkPower();
      }
      
      override public function createMyBuffBySkillConfigVo(param1:SkillConfigVO, param2:String = "") : void
      {
         if(isDie || deleted)
         {
            return;
         }
         super.createMyBuffBySkillConfigVo(param1,param2);
      }
      
      private function showBuffIconNum(param1:String) : void
      {
         var _loc4_:int = 0;
         var _loc3_:Number = NaN;
         var _loc2_:BuffIcon = null;
         _loc4_ = 0;
         while(_loc4_ < buffIds.length)
         {
            _loc3_ = Number(buffIds[_loc4_]);
            _loc2_ = BossBleedContainerMediator(ApplicationFacade.getInstance().retrieveMediator("BossBleedContainerMediator")).getBuffById(_loc3_);
            if(_loc2_)
            {
               _loc2_.createNum(param1);
            }
            _loc4_++;
         }
      }
      
      private function checkPower() : void
      {
         if(_currPower >= this.powerMax)
         {
            _addPowerNextCd = GameFrame.time + this.powerNextCd;
            BuffModelManager.getIns().createBuff(this.powerBuffs,null,1,this.userVo);
            _currPower = 0;
            showBuffIconNum("");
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
      
      override public function destory() : void
      {
         _skill2 = {};
         super.destory();
      }
   }
}

