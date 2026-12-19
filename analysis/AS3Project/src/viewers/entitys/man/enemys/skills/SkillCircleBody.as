package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.SkillEntity;
   
   public class SkillCircleBody extends SkillEntity
   {
      
      private var cb:Body;
      
      public function SkillCircleBody(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function updateBodyVelocity(param1:Vec2) : void
      {
         if(cb)
         {
            this.body.position = cb.position;
         }
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
      }
      
      public function add(param1:Body) : void
      {
         this.cb = param1;
      }
      
      override public function updateDisplay() : void
      {
         super.updateDisplay();
         if(cb)
         {
            this.display.rotation = this.cb.rotation * 180 / 3.141592653589793;
         }
      }
      
      override public function destory() : void
      {
         super.destory();
         if(this.cb && this.cb.space)
         {
            this.cb.space.bodies.remove(this.cb);
         }
      }
   }
}

