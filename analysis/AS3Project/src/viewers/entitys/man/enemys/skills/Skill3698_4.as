package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3698_4 extends SkillEntity
   {
      
      public function Skill3698_4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         clearShoot();
         setVelocity(0,0);
         GameFrame.juggler.delayCall(super.toIdle,1254);
      }
      
      override public function toIdle() : void
      {
      }
   }
}

