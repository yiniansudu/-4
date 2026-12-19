package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import models.constants.ManType;
   import models.managers.BattleModelManager;
   import models.vo.SkillConfigVO;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4208 extends MonsterEntity
   {
      
      private var _offset:Point;
      
      private var _master:Entity;
      
      private var _lifeTime:int;
      
      private var _timeUp:Boolean;
      
      public function E4208()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         this.isHide = true;
         this.userVo.canNotAddBuff = true;
         this.userVo.noAddBuff = true;
         if(this.userVo.configVo.param2)
         {
            this.setLifeTime(this.userVo.configVo.param2.lifeTime || 1000);
         }
         else
         {
            this.setLifeTime(1000);
         }
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startSkill1();
      }
      
      private function startSkill1() : void
      {
         if(_lifeTime < 0)
         {
            return;
         }
         GameFrame.juggler.delayCall(toskill1,_lifeTime);
      }
      
      private function toskill1() : void
      {
         if(!isDie && !deleted)
         {
            _timeUp = true;
            toAttack(71);
         }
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
         if(_attackSkillConfigvo && _attackUserVo)
         {
            if(_attackUserVo.type == "role" || _attackUserVo.type == ManType.HORSE)
            {
               return BattleModelManager.isAttack(_attackSkillConfigvo,_attackUserVo);
            }
            return false;
         }
         return super.CollideBeforeCan();
      }
      
      override protected function OnHurtAfter(param1:int, param2:SkillConfigVO) : void
      {
         super.OnHurtAfter(param1,param2);
         if(param1 > 0)
         {
            goToDieNoKillBySelf();
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            if(!_timeUp)
            {
               goToDieNoKillBySelf();
            }
            else
            {
               goToDie();
            }
            return;
         }
         super.onAnimationPlayComplete();
      }
      
      override public function setToDie() : void
      {
         super.setToDie();
      }
   }
}

