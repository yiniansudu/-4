package viewers.entitys.man.enemys
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import modules.skywars.RigidBody;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4143 extends MonsterEntity
   {
      
      private var skill4_hurtDamage:int;
      
      private var _temp_skill4_hurtDamage:int;
      
      private var isAttack3:Boolean;
      
      private var rigid:RigidBody;
      
      private var _attackedMans:Object = {};
      
      private var skill2_lockPos:Array;
      
      private var reduceBuffCd:int;
      
      private var attackedStiff:Object;
      
      private var _fire4:int;
      
      private var noCatchMids:Array;
      
      private var skill2_targetOffset:Array;
      
      private var skill2_targetMoveTime:int;
      
      private var isSkill4:Boolean;
      
      public function E4143()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.skill2_targetOffset = [0,0];
         this.skill2_targetMoveTime = 1000;
         try
         {
            if(this.userVo.configVo.param2)
            {
               this.skill4_hurtDamage = this.userVo.configVo.param2.skill4.damage;
               this.skill2_targetOffset = this.userVo.configVo.param2.skill2.targetOffset;
               this.skill2_targetMoveTime = this.userVo.configVo.param2.skill2.targetMoveTime;
            }
         }
         catch(error:Error)
         {
            this.skill2_targetOffset = [0,0];
            this.skill2_targetMoveTime = 1000;
         }
         this.noCatchMids = [];
         this._temp_skill4_hurtDamage = this.skill4_hurtDamage || 0;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc7_:Object = null;
         var _loc4_:PlayerEntity = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         super.advanceTime(param1);
         if(isAttack3 && currentActionState != 43)
         {
            resumeai();
            isAttack3 = false;
         }
         for(var _loc8_ in this._attackedMans)
         {
            _loc7_ = this._attackedMans[_loc8_];
            _loc4_ = _loc7_.man;
            _loc5_ = int(_loc7_.pos[0]);
            _loc6_ = int(_loc7_.pos[1]);
            _loc7_.currTime -= param1;
            if(_loc7_.currTime > 0)
            {
               if(_loc4_.body)
               {
                  _loc3_ = _loc5_ - _loc4_.position.x;
                  _loc2_ = _loc6_ - _loc4_.position.y;
                  _loc3_ *= param1 / _loc7_.time;
                  _loc2_ *= param1 / _loc7_.time;
                  _loc5_ = _loc4_.body.position.x + _loc3_;
                  _loc6_ = _loc4_.body.position.y + _loc2_;
                  _loc4_.body.position.setxy(_loc5_,_loc6_);
               }
            }
            else
            {
               delete this._attackedMans[_loc8_];
               resetHurtman(_loc4_);
            }
         }
         if(isSkill4 && currentActionState != 74)
         {
            isSkill4 = false;
            removeai();
            isAttack3 = true;
            toIdle();
            toAttack(43);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 74)
         {
            this._temp_skill4_hurtDamage = this.skill4_hurtDamage || 0;
         }
      }
      
      override protected function onDamage(param1:Number) : void
      {
         super.onDamage(param1);
         if(currentActionState == 74)
         {
            this._temp_skill4_hurtDamage += param1;
            if(this._temp_skill4_hurtDamage <= 0)
            {
               removeai();
               isAttack3 = true;
               toIdle();
               toAttack(43);
            }
         }
      }
      
      private function resetRigidPos() : void
      {
         var _loc1_:Vector2D = this.position.clone();
         _loc1_.x += this.direction * 60;
         _loc1_.y -= 100;
         rigid.position = _loc1_;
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
         if(param3.assetLink[0] != "effect2_2")
         {
            return;
         }
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
         {
            _loc4_ = [this.position.x + this.direction * this.skill2_targetOffset[0],this.position.y];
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
            toPauseAI();
            isCloseAI = true;
            toAttack(74);
            isSkill4 = true;
         }
      }
      
      override public function destory() : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc5_:int = 0;
         var _loc1_:MonsterEntity = null;
         for each(var _loc3_:Object in this._attackedMans)
         {
            _loc2_ = _loc3_.man;
            resetHurtman(_loc2_);
         }
         _attackedMans = {};
         var _loc4_:Vector.<Entity> = BattleModelManager.getIns().getPlayerByEntityChars(4147);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc5_] as MonsterEntity;
            if(_loc1_)
            {
               _loc1_.goToDie();
            }
            _loc5_++;
         }
         super.destory();
      }
   }
}

