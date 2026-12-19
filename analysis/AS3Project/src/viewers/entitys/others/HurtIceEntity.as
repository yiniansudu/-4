package viewers.entitys.others
{
   import com.game.engine.utils.Timer;
   import nape.geom.Vec2;
   import viewers.entitys.Entity;
   
   public class HurtIceEntity extends HurtEntity
   {
      
      private var _in:Boolean;
      
      private var _timer:Timer;
      
      public function HurtIceEntity()
      {
         super();
      }
      
      override public function attack(param1:int = 41) : void
      {
         param1 = 41;
         super.attack(param1);
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = new Timer(cdOK,skillConfigVo.cd);
         _timer.start();
      }
      
      override protected function onShootByVel(param1:Vec2) : void
      {
         super.onShootByVel(param1);
      }
      
      private function cdOK() : void
      {
         skillConfigVo.nowCD = 0;
         if(_in)
         {
            attack();
         }
      }
      
      override protected function onAnimationPlayComplete() : void
      {
         toIdle();
      }
      
      override public function trigger(param1:Entity) : void
      {
         if(skillConfigVo.nowCD == 0)
         {
            skillConfigVo.nowCD = skillConfigVo.cd;
            super.trigger(param1);
         }
         _in = true;
      }
      
      override public function outTrigger(param1:Entity) : void
      {
         super.outTrigger(param1);
         _in = false;
      }
      
      override public function destory() : void
      {
         super.destory();
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = null;
      }
   }
}

