package viewers.entitys.man.enemys
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.managers.BattleModelManager;
   import models.managers.BuffModelManager;
   import models.managers.SkillModelManager;
   import models.vo.BuffVO;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4239 extends MonsterEntity
   {
      
      private var _isSkill1:Boolean;
      
      private var respawnTime:int;
      
      private var _lifeTime:int;
      
      private var _checkBuffId:int;
      
      private var _attackedMans:Object = {};
      
      private var _skill1:Boolean;
      
      public function E4239()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            this._lifeTime = int(this.userVo.configVo.param2.lifeTime) || 10000;
            this._checkBuffId = int(this.userVo.configVo.param2.checkBuffId) || 87000801;
         }
         catch(error:Error)
         {
            this._lifeTime = 10000;
            this._checkBuffId = 87000801;
         }
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         this.setLayerIndex(999);
         BattleMap.Ins.swapManLayerChild();
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(currentActionState == -1)
         {
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function getSkillConfigVo(param1:int) : SkillConfigVO
      {
         if(param1 == -1)
         {
            if(!_manConfigVo.skills["appearSkill"])
            {
               _manConfigVo.skills["appearSkill"] = SkillModelManager.getIns().getSkillConfigVOByID(MonsterConfigVO(this._manConfigVo).appearSkill).clone();
            }
            return _manConfigVo.skills["appearSkill"];
         }
         return super.getSkillConfigVo(param1);
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(!BattleModelManager.isAttack(param2,_attackUserVo,false) || this._skill1)
         {
            param1 = 0;
         }
         return super.onHurtCalDamageAfter(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc7_:int = 0;
         var _loc3_:BuffVO = null;
         var _loc4_:Array = null;
         var _loc8_:PlayerEntity = null;
         var _loc9_:Array = null;
         var _loc10_:int = 0;
         var _loc11_:BuffVO = null;
         var _loc12_:Vector.<ICollide> = null;
         super.advanceTime(param1);
         if(currentActionState == -1)
         {
         }
         var _loc6_:Array = [];
         _loc12_ = BattleModelManager.getIns().getOtherCamps(this.userVo.campId);
         for each(var _loc13_ in _loc12_)
         {
            _loc8_ = _loc13_ as PlayerEntity;
            if(_loc8_)
            {
               _loc9_ = BuffModelManager.getIns().getManAllBuffsByEid(_loc8_.userVo.entitieId);
               if(_loc9_)
               {
                  _loc10_ = 0;
                  while(_loc10_ < _loc9_.length)
                  {
                     _loc11_ = _loc9_[_loc10_];
                     if(_loc11_ && _loc11_.attUserVo && _loc11_.attUserVo.entitieId == this.userVo.entitieId)
                     {
                        _loc6_.push(_loc11_);
                     }
                     _loc10_++;
                  }
               }
            }
         }
         _loc7_ = 0;
         while(_loc7_ < _loc6_.length)
         {
            _loc3_ = _loc6_[_loc7_];
            if(_loc3_.config.id == this._checkBuffId)
            {
               if(!this._attackedMans.hasOwnProperty(_loc3_.userVo.entitieId))
               {
                  _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_loc3_.userVo.entitieId) as PlayerEntity;
                  if(!(_loc2_.deleted || _loc2_.isDie || !_loc2_.body || !this.body))
                  {
                     _loc2_.bodyPosition.setxy(this.bodyPosition.x,this.bodyPosition.y);
                     this._attackedMans[_loc2_.entitieId] = {
                        "man":_loc2_,
                        "fixPos":[_loc2_.body.position.x,_loc2_.body.position.y]
                     };
                     if(_loc2_.AI)
                     {
                        _loc2_.AI.destroyByStop();
                     }
                     _loc2_.clearStiff();
                     _loc2_.toIdle();
                     _loc2_.isReadyCanAI = false;
                     _loc2_.setCanSkill(false);
                     _loc2_.canWalk = false;
                  }
               }
            }
            _loc7_++;
         }
         for each(var _loc5_ in this._attackedMans)
         {
            _loc2_ = _loc5_.man;
            _loc4_ = _loc5_.fixPos;
            if(_loc2_ && _loc2_.body)
            {
               _loc2_.body.velocity.setxy(0,0);
               _loc2_.bodyPosition.setxy(_loc4_[0],_loc4_[1]);
            }
         }
         if(this._lifeTime > 0)
         {
            this._lifeTime -= param1;
            if(this._lifeTime <= 0)
            {
               this._lifeTime = 0;
               _skill1 = true;
               toAttack(71);
               this.respawnTime = this._armature.armatureData.getAnimationData("effect1").duration;
            }
         }
         if(this._skill1)
         {
            if(this.respawnTime > 0)
            {
               this.respawnTime -= param1;
               if(this.respawnTime <= 0)
               {
                  this.goToDie();
               }
            }
         }
      }
      
      override public function goToDie() : void
      {
         var _loc1_:PlayerEntity = null;
         super.goToDie();
         for each(var _loc2_ in this._attackedMans)
         {
            _loc1_ = _loc2_.man;
            resetHurtman(_loc1_);
            _loc1_.backBodyGravity();
         }
         _attackedMans = {};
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
         param1.setCanSkill(true);
         param1.canWalk = true;
         param1.isReadyCanAI = true;
      }
      
      override public function destory() : void
      {
         var _loc1_:PlayerEntity = null;
         for each(var _loc2_ in this._attackedMans)
         {
            _loc1_ = _loc2_.man;
            resetHurtman(_loc1_);
         }
         _attackedMans = {};
         super.destory();
      }
   }
}

