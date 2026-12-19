package viewers.entitys.man.enemys.skills
{
   import com.game.engine.core.GameFrame;
   import models.vo.SkillConfigVO;
   import nape.geom.Vec2;
   import viewers.entitys.man.SkillEntity;
   
   public class E3613_Effect4 extends SkillEntity
   {
      
      private var _isFirst:Boolean = true;
      
      private var _wait:Boolean = false;
      
      public function E3613_Effect4(param1:String, param2:SkillConfigVO)
      {
         super(param1,param2);
      }
      
      override protected function shootEnd() : void
      {
         if(_isFirst == false)
         {
            super.shootEnd();
            return;
         }
         if(_isFirst == true)
         {
            if(!_wait)
            {
               clearShoot();
               maxVelocity.y = 0;
               onClearShootAfter();
               setVelocity(0,0);
               _wait = true;
               GameFrame.juggler.delayCall(back,1650);
            }
         }
      }
      
      override public function toIdle() : void
      {
         if(_wait)
         {
            return;
         }
         super.toIdle();
      }
      
      private function back() : void
      {
         if(isDie || deleted)
         {
            return;
         }
         _isFirst = false;
         shoot();
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         if(_isFirst == false)
         {
            param1.x *= -1;
            param1.y *= -1;
         }
         super.onShootByVel(param1);
      }
   }
}

