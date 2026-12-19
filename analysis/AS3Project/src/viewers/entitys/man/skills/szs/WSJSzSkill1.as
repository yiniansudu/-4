package viewers.entitys.man.skills.szs
{
   import models.vo.SkillConfigVO;
   
   public class WSJSzSkill1 extends SZSkill
   {
      
      public function WSJSzSkill1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function toNext() : void
      {
         super.toNext();
      }
      
      override protected function getSkillconfig2() : SkillConfigVO
      {
         return skillConfigVo.subs[0];
      }
   }
}

