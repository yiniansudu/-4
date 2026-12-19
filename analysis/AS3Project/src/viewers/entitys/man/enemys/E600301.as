package viewers.entitys.man.enemys
{
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.MonsterEntity;
   
   public class E600301 extends MonsterEntity
   {
      
      public function E600301()
      {
         super();
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         super.onHurtVelocity(param1);
      }
      
      override protected function onHurtVelocity2(param1:Vec2, param2:SkillConfigVO) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity2(param1,param2);
      }
   }
}

