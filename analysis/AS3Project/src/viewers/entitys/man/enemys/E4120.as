package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import nape.geom.Vec2;
   import viewers.container.BattleMap;
   import viewers.entitys.man.MonsterEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class E4120 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      private var attackHitNum:int = -1;
      
      private var _hitNum:int = 0;
      
      private var _attackedMans:Object = {};
      
      public function E4120()
      {
         super();
      }
      
      private function startDie() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(goToDie,_lifeTime);
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         try
         {
            this.attackHitNum = this.userVo.configVo.param2.attackHitNum;
         }
         catch(error:Error)
         {
         }
         if(attackHitNum < 1)
         {
            attackHitNum = 1;
         }
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
         this.setLayerIndex(999);
         BattleMap.Ins.swapManLayerChild();
         this.isHide = true;
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      override protected function buildAppear() : void
      {
         super.buildAppear();
         toIdle();
         toSkill(-1);
      }
      
      override public function handOnFloor(param1:InteractionCallback) : void
      {
         if(currentActionState == -1)
         {
            return;
         }
         super.handOnFloor(param1);
      }
      
      override protected function CollideBeforeCan() : Boolean
      {
         if(currentActionState == -1)
         {
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override protected function onHurtCalDamageAfter(param1:int, param2:SkillConfigVO) : int
      {
         if(!BattleModelManager.isAttack(param2,_attackUserVo,false))
         {
            param1 = 0;
         }
         return super.onHurtCalDamageAfter(param1,param2);
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(param1 > 0)
         {
            _hitNum = _hitNum + 1;
            if(_hitNum >= this.attackHitNum)
            {
               this.goToDie();
            }
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         var _loc2_:PlayerEntity = null;
         var _loc3_:Vec2 = null;
         super.advanceTime(param1);
         for each(var _loc4_:Object in this._attackedMans)
         {
            _loc2_ = _loc4_.man;
            if(_loc2_ && _loc2_.body)
            {
               _loc3_ = this.body.position.sub(_loc2_.body.position);
               _loc3_ = _loc3_.mul(0.1);
               _loc2_.body.position.setxy(_loc2_.body.position.x + _loc3_.x,_loc2_.body.position.y + _loc3_.y);
            }
         }
      }
      
      override public function attacked2(param1:PlayerEntity, param2:int, param3:SkillConfigVO = null) : void
      {
         super.attacked2(param1,param2,param3);
         if(!this._attackedMans.hasOwnProperty(param1.entitieId))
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
            param1.setCanSkill(false);
            param1.canWalk = false;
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
         param1.setCanSkill(true);
         param1.canWalk = true;
         param1.isReadyCanAI = true;
      }
      
      override public function destory() : void
      {
         var _loc1_:PlayerEntity = null;
         for each(var _loc2_:Object in this._attackedMans)
         {
            _loc1_ = _loc2_.man;
            resetHurtman(_loc1_);
         }
         _attackedMans = {};
         super.destory();
      }
   }
}

