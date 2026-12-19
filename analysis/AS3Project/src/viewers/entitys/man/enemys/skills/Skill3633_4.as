package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3633_4 extends SkillEntity
   {
      
      public function Skill3633_4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function toNext() : void
      {
         super.toNext();
         var _loc2_:SkillConfigVO = getSkillconfig2();
         _loc2_.shootTime = -1;
         _loc2_.shootFrame = -1;
         _loc2_.assetLink = null;
         _loc2_.x = 0;
         _loc2_.y = 0;
         _loc2_.arrow = 0;
         _loc2_.gravity = 0;
         _loc2_.shootTime = 8000;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         var _loc1_:SkillEntity = addSKillEntity("effect4_2",_loc2_,this.position,true,this.userVo.campId);
      }
   }
}

