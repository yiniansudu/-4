package viewers.entitys.horses.skills
{
   import models.vo.BodyUserData;
   import nape.dynamics.Arbiter;
   import viewers.entitys.Entity;
   import viewers.entitys.horses.ZQEntity;
   
   public class ZQAoyi extends Entity
   {
      
      private var zq:ZQEntity;
      
      public function ZQAoyi(param1:ZQEntity)
      {
         super();
         this.zq = param1;
      }
      
      override public function handAnyCollided(param1:BodyUserData, param2:Arbiter = null) : void
      {
         super.handAnyCollided(param1,param2);
         this.zq.toAoyiSubSkill();
         this.destory();
      }
   }
}

