package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3729_2 extends SkillEntity
   {
      
      public function Skill3729_2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         this.shootEnd();
      }
      
      override protected function getSkillconfig2() : SkillConfigVO
      {
         var _loc1_:SkillConfigVO = super.getSkillconfig2();
         _loc1_.noDamge = true;
         return _loc1_;
      }
      
      override protected function reSetSkc2(param1:SkillConfigVO) : void
      {
         super.reSetSkc2(param1);
         param1.shootSpeedX = param1.shootSpeedY = 0;
         param1.shootTime = 8000;
      }
      
      override protected function getSkill2Loop() : Boolean
      {
         return true;
      }
   }
}

