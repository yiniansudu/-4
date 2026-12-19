package viewers.entitys.man.enemys.skills
{
   import com.game.engine.battle.interfaces.ICollide;
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   import viewers.entitys.man.enemys.E3478;
   
   public class Skill3478 extends SkillEntity
   {
      
      public function Skill3478(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function collided(param1:ICollide, param2:ICollide) : void
      {
         if(param2 is E3478)
         {
            return;
         }
         super.collided(param1,param2);
      }
   }
}

