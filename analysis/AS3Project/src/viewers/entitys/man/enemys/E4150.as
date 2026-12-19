package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.man.MonsterEntity;
   
   public class E4150 extends MonsterEntity
   {
      
      public function E4150()
      {
         super();
         this.dieVelocity.setXY(0,0);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         super.checkZhaoHuan(param1);
         if(param1 == dieSkillConfigVo)
         {
            releaseSkc(dieSkillConfigVo,true);
         }
      }
   }
}

