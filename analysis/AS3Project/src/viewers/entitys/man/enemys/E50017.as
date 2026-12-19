package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import viewers.entitys.Entity;
   import viewers.entitys.man.MonsterEntity;
   
   public class E50017 extends MonsterEntity
   {
      
      public function E50017()
      {
         super();
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1.summonCoord)
         {
            param1.summonCoord.x = -200;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = -100;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 0;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 100;
         }
         super.checkZhaoHuan(param1);
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 200;
         }
         super.checkZhaoHuan(param1);
      }
      
      override public function addSon(param1:Entity) : void
      {
         super.addSon(param1);
      }
   }
}

