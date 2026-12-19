package viewers.entitys.man.skills.szs
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   
   public class SZSkillArrowGround extends SZSkill2
   {
      
      public function SZSkillArrowGround(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         this.shootEnd();
      }
   }
}

