package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   
   public class SkillArrowGround2 extends SkillArrowGround
   {
      
      public function SkillArrowGround2(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function getSkillconfig2() : SkillConfigVO
      {
         var _loc1_:SkillConfigVO = super.getSkillconfig2();
         if(_loc1_)
         {
            _loc1_.noDamge = false;
         }
         return _loc1_;
      }
   }
}

