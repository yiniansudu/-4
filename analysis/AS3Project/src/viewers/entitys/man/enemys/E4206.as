package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import flash.geom.Point;
   import nape.callbacks.InteractionCallback;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4206 extends MonsterEntity
   {
      
      private var _offset:Point;
      
      private var _master:Entity;
      
      private var _lifeTime:int;
      
      private var _timeUp:Boolean;
      
      public function E4206()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
         if(this.userVo.configVo.param2)
         {
            this.setLifeTime(this.userVo.configVo.param2.lifeTime || 15000);
         }
         else
         {
            this.setLifeTime(15000);
         }
      }
      
      override public function toAttack(param1:int) : void
      {
         super.toAttack(param1);
         if(currentActionState == 74)
         {
            this.isUnbeatable = true;
            this.userVo.isWuDi = true;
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
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 74)
         {
            goToDieNoKillBySelf();
            this.display.visible = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

