package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import models.vo.SkillConfigVO;
   import nape.dynamics.Arbiter;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.SkillEntity;
   
   public class Skill3277_4 extends SkillEntity
   {
      
      private var cb:Body;
      
      private var _onCollideGroundCb:Function;
      
      public function Skill3277_4(param1:String, param2:SkillConfigVO)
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
         this._onCollideGroundCb && this._onCollideGroundCb(param1,cb.position.copy());
      }
      
      override public function advanceTime(param1:Number) : void
      {
         super.advanceTime(param1);
         if(body)
         {
            body.rotation = this.display.rotation / 180 * 3.141592653589793;
         }
      }
      
      public function add(param1:Body, param2:Function = null) : void
      {
         this.cb = param1;
         this._onCollideGroundCb = param2;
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

