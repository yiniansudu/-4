package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4217 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      public function E4217()
      {
         super();
      }
      
      override public function onCreateAfter() : void
      {
         super.onCreateAfter();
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
            toAttack(71);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            goToDieNoKillBySelf();
            this.display.visible = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

