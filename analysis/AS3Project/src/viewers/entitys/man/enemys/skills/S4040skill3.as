package viewers.entitys.man.enemys.skills
{
   import models.vo.BodyUserData;
   import nape.dynamics.Arbiter;
   import viewers.entitys.Entity;
   import viewers.entitys.man.enemys.E4040;
   
   public class S4040skill3 extends Entity
   {
      
      private var zq:E4040;
      
      private var hitNum:int;
      
      private var totalHitNum:int;
      
      public function S4040skill3(param1:E4040, param2:int)
      {
         super();
         this.zq = param1;
         totalHitNum = param2;
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         if(param1 && param1.group == "ground")
         {
            this.zq.toEffect3_2();
            hitNum = hitNum + 1;
            if(hitNum == this.totalHitNum)
            {
               this.zq.toEffect32();
               this.destory();
            }
         }
      }
   }
}

