package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import nape.phys.Body;
   
   public class E600401 extends EDelayDie
   {
      
      public function E600401()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
      }
      
      override protected function toddd(param1:int) : void
      {
         param1 = 5000;
         super.toddd(param1);
      }
      
      override protected function getNeedReleaseDieSkill() : Boolean
      {
         return this.isKillBySelf;
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(this.isKillBySelf)
         {
            super.checkZhaoHuan(param1);
         }
      }
   }
}

