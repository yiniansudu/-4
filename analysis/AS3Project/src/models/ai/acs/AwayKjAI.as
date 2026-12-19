package models.ai.acs
{
   import com.game.engine.core.GameFrame;
   import com.game.engine.utils.SimpleTextLog;
   import nape.geom.Vec2;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class AwayKjAI extends AIBasic
   {
      
      private var awayTarget:PlayerEntity;
      
      private var _interTime:Number = 0;
      
      private var speed:Number;
      
      private var _vel:Vec2;
      
      public function AwayKjAI(param1:ManEntity, param2:PlayerEntity, param3:int, param4:Number)
      {
         _totalTime = param3;
         this.awayTarget = param2;
         this.speed = param4;
         SimpleTextLog.getIns().log2("time=" + param3,"speed=" + param4);
         super(param1);
      }
      
      override protected function init() : void
      {
         reP();
         super.init();
      }
      
      private function reP() : void
      {
         var _loc1_:int = 1;
         if(target.position.x < awayTarget.position.x)
         {
            _loc1_ = -1;
         }
         if(target.screenRange)
         {
            if(target.position.x - 50 <= target.screenRange.x)
            {
               _loc1_ = 1;
            }
            else if(target.position.x + 50 >= target.screenRange.x + target.screenRange.width)
            {
               _loc1_ = -1;
            }
         }
         if(target.userVo.isPk)
         {
            target.toRun();
         }
         else
         {
            target.toWalk();
         }
         if(!target.getCanMove() || PlayerEntity(target).buff_yuan_xian)
         {
            _loc1_ = 0;
         }
         _vel = new Vec2(this.speed * _loc1_,0);
         target.updateDirection(_loc1_);
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(PlayerEntity(target) && _vel)
         {
            PlayerEntity(target).updateBodyVelocityNow(_vel);
         }
         _nowTime += param1;
         _interTime += param1;
         if(_interTime >= 1000)
         {
            _interTime -= 1000;
            reP();
         }
         if(_nowTime >= _totalTime)
         {
            destroy();
            return;
         }
         super.advanceTime(param1);
      }
      
      override public function destroy() : void
      {
         if(_deleted)
         {
            return;
         }
         _deleted = true;
         if(PlayerEntity(target) && _vel)
         {
            _vel.setxy(0,0);
            PlayerEntity(target).updateBodyVelocityNow(_vel);
            PlayerEntity(target).toIdle();
         }
         if(GameFrame.juggler)
         {
            GameFrame.juggler.remove(this);
         }
      }
   }
}

