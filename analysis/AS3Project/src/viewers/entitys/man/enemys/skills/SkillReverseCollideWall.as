package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillReverseCollideWall extends SkillEntity
   {
      
      private var _vel:Vec2;
      
      public function SkillReverseCollideWall(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(!_vel)
         {
            _vel = param1.copy();
         }
         super.onShootByVel(param1);
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         var _loc3_:Vec2 = null;
         super.handAnyCollided(param1,param2);
         if(_vel)
         {
            _loc3_ = _vel;
            _loc3_.x *= -1;
            onShootByVel(_loc3_);
         }
      }
   }
}

