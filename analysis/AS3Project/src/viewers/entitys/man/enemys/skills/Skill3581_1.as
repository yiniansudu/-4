package viewers.entitys.man.enemys.skills
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3581_1 extends SkillEntity
   {
      
      public function Skill3581_1(param1:String, param2:SkillConfigVO)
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
         _loc2_.shootTime = 2000;
         _loc2_.shootSpeedX = 0;
         _loc2_.shootSpeedY = 0;
         _loc2_.fadeToAlpha = true;
         var _loc1_:SkillEntity = addSKillEntity("effect1_3",_loc2_,this.position,true,0);
      }
   }
}

