package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3267_2 extends SkillEntity
   {
      
      public function Skill3267_2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         var _loc3_:SkillConfigVO = this.skillConfigVo.clone();
         _loc3_.arrow = 0;
         _loc3_.shootSpeedX = _loc3_.shootSpeedY = 0;
         addSKillEntity("effect2_2",_loc3_,this.position.clone(),false,2);
         this.shootEnd();
      }
   }
}

