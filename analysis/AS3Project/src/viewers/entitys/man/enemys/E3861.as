package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3861 extends MonsterEntity
   {
      
      private var _lifeTime:int;
      
      private var wall1:Body;
      
      private var shapeScale:Number = 2;
      
      public function E3861()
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
         this.userVo.canNotAddBuff = true;
         this.setLifeTime(this.userVo.configVo.param2.lifeTime || 10000);
      }
      
      public function setLifeTime(param1:int) : void
      {
         _lifeTime = param1;
         startDie();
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
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
   }
}

