package viewers.entitys.man.pets
{
   import models.vo.SkillConfigVO;
   
   public class P2001220 extends P2001230
   {
      
      public function P2001220()
      {
         super();
         this.sonPos = [100,150];
      }
      
      override protected function ZhaoHuan2(param1:SkillConfigVO) : void
      {
         this.checkZhaoHuan2(param1);
         this.checkZhaoHuan2(param1);
      }
      
      override protected function getSummonTime() : int
      {
         return 858;
      }
   }
}

