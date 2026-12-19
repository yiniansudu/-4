package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3628_4 extends SkillEntity
   {
      
      private var _vel:Vec2;
      
      private var _accelerationMax:Number;
      
      public function Skill3628_4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      public function init_walkX_accelerationMax(param1:int) : void
      {
         if(param1 > 0)
         {
            update_walkX_accelerationMax(param1);
         }
      }
      
      public function update_walkX_accelerationMax(param1:Number) : void
      {
         this._accelerationMax = param1;
         this._walkX_accelerationMax = this._accelerationMax;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(!_vel)
         {
            _vel = param1.copy();
         }
         super.onShootByVel(param1);
         if(isNaN(_accelerationMax) == false)
         {
            this._walkX_accelerationMax = this._accelerationMax;
         }
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         var _loc3_:Vec2 = _vel;
         _loc3_.x *= -1;
         onShootByVel(_loc3_);
      }
   }
}

