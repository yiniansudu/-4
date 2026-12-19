package viewers.entitys.man.enemys
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import nape.phys.Body;
   import viewers.entitys.man.MonsterEntity;
   
   public class E3431 extends MonsterEntity
   {
      
      public function E3431()
      {
         super();
      }
      
      override public function setPhysicsBody(param1:Body) : void
      {
         super.setPhysicsBody(param1);
         GameFrame.juggler.delayCall(toAttack,10000,71);
      }
      
      override protected function onHurtVelocity(param1:Vec2) : void
      {
         param1.setxy(0,0);
         super.onHurtVelocity(param1);
      }
      
      override protected function checkZhaoHuan(param1:SkillConfigVO) : void
      {
         if(param1.summonCoord)
         {
            param1.summonCoord.x = 0;
         }
         super.checkZhaoHuan(param1);
         if(currentActionState == 71)
         {
            if(param1.summonCoord)
            {
               param1.summonCoord.x = 20;
            }
            super.checkZhaoHuan(param1);
            if(param1.summonCoord)
            {
               param1.summonCoord.x = 40;
            }
            super.checkZhaoHuan(param1);
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         if(_actionState == 71)
         {
            goToDie();
            this.display.visible = false;
            return;
         }
         super.onAnimationPlayComplete();
      }
   }
}

