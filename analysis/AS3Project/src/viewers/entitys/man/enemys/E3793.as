package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3793 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      public function E3793()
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
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1 == this.dieSkillConfigVo)
         {
            this.releaseSkc(param1);
            return;
         }
         super.checkZhaoHuan(param1);
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
      }
      
      override public function updateDirection(param1:int) : void
      {
         super.updateDirection(param1);
      }
   }
}

