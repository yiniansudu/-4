package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.managers.SkillModelManager;
   import models.vo.MonsterConfigVO;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4237 extends MonsterEntity
   {
      
      private var _isSkill1:Boolean;
      
      private var respawnTime:int;
      
      private var _lifeTime:int;
      
      public function E4237()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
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
         if(this.isKillBySelf)
         {
            return;
         }
         super.toAttack(param1);
         if(param1 == 71)
         {
            _isSkill1 = true;
            this.respawnTime = this._armature.armatureData.getAnimationData("effect1").duration;
         }
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(this.respawnTime > 0)
         {
            this.respawnTime -= param1;
            if(this.respawnTime <= 0)
            {
               this.goToDie();
            }
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            _isSkill1 = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function goToDie() : void
      {
         if(_isSkill1)
         {
            return;
         }
         super.goToDie();
      }
   }
}

