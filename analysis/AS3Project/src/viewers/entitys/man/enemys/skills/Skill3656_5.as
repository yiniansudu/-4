package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3656_5 extends SkillEntity
   {
      
      public var callBack:Function;
      
      public function Skill3656_5(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         if(this.body && param1.group == "ground")
         {
            this.body.velocity.setxy(0,0);
            this.setMaxVelx(0);
            canWalk = false;
            this.skillConfigVo.shootSpeedX = 0;
            if(Boolean(callBack))
            {
               callBack(this.position.clone());
            }
            this.shootEnd();
         }
      }
   }
}

