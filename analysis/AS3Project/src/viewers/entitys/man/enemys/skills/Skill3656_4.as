package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3656_4 extends SkillEntity
   {
      
      public function Skill3656_4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         var _loc4_:SkillConfigVO = null;
         var _loc3_:SkillEntity = null;
         super.handAnyCollided(param1,param2);
         if(this.body && param1.group == "ground")
         {
            this.body.velocity.setxy(0,0);
            this.setMaxVelx(0);
            canWalk = false;
            this.skillConfigVo.shootSpeedX = 0;
            _loc4_ = getSkillconfig2();
            _loc4_.shootTime = -1;
            _loc4_.shootFrame = -1;
            _loc4_.assetLink = null;
            _loc4_.x = 0;
            _loc4_.y = 0;
            _loc4_.arrow = 0;
            _loc4_.gravity = 0;
            _loc4_.shootTime = 8000;
            _loc4_.shootSpeedX = 0;
            _loc4_.shootSpeedY = 0;
            _loc3_ = addSKillEntity("effect4_2",_loc4_,this.position,true,this.userVo.campId,1,2,2,this.layerIndex - 1);
            this.shootEnd();
         }
      }
   }
}

