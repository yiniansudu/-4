package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3168 extends MonsterEntity
   {
      
      public function E3168()
      {
         super();
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return true;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(goToDie,10000);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
         if(isKillBySelf)
         {
            super.checkZhaoHuan(param1);
            super.checkZhaoHuan(param1);
         }
      }
   }
}

