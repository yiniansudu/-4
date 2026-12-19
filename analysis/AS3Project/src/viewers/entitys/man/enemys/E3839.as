package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3839 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      public function E3839()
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
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
   }
}

