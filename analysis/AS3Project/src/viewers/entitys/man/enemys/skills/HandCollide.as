package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import nape.dynamics.Arbiter;
   import viewers.entitys.Entity;
   
   public class HandCollide extends Entity
   {
      
      private var begin:Function;
      
      private var end:Function;
      
      public function HandCollide(param1:Function, param2:Function)
      {
         super();
         this.end = param2;
         this.begin = param1;
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         begin && begin(param1);
      }
      
      override public function handAnyCollidedEnd(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollidedEnd(param1,param2);
         end && end(param1);
      }
   }
}

