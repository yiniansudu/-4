package viewers.entitys.man.skills.zwj2
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.phys.Body;
   import viewers.entitys.man.SkillEntity;
   
   public class Z2e1 extends SkillEntity
   {
      
      private var _chuiZi:SkillEntity;
      
      public function Z2e1(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      public function get chuiZi() : SkillEntity
      {
         return _chuiZi;
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         param1.shapes.at(0).filter.collisionGroup = 1;
         param1.shapes.at(0).filter.collisionMask = 2048;
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         var _loc3_:SkillConfigVO = this.skillConfigVo.clone();
         _loc3_.arrow = 0;
         _loc3_.shootSpeedX = _loc3_.shootSpeedY = 0;
         _loc3_.x = _loc3_.y = 0;
         _loc3_.gravity = 0;
         _chuiZi = addSKillEntity("effect1_2",_loc3_,this.position.clone(),true,0);
         this.shootEnd();
      }
   }
}

