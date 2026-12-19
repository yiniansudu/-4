package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillArrowGround_huoQiLing3 extends SkillEntity
   {
      
      public function SkillArrowGround_huoQiLing3(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         var _loc3_:SkillConfigVO = this.skillConfigVo.clone();
         _loc3_.arrow = 0;
         _loc3_.shootSpeedX = _loc3_.shootSpeedY = 0;
         _loc3_.shootTime = 1400;
         addSKillEntity("effect3_2",_loc3_,this.position.clone(),true,this.userVo.campId);
         this.shootEnd();
      }
   }
}

