package models.ai.acs
{
   import models.managers.BattleModelManager;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class AwayAI extends AIBasic
   {
      
      private var awayTarget:PlayerEntity;
      
      private var timeArr:Array;
      
      private var _interTime:Number = 0;
      
      public function AwayAI(param1:ManEntity, param2:PlayerEntity, param3:Array)
      {
         this.timeArr = param3;
         this.awayTarget = param2;
         super(param1);
      }
      
      override protected function init() : void
      {
         reP();
         if(timeArr.length > 1)
         {
            _totalTime = int(timeArr[0]) + BattleModelManager.getIns().getRandom() * (int(timeArr[1]) - int(timeArr[0]));
         }
         else
         {
            _totalTime = int(timeArr[0]);
         }
         super.init();
      }
      
      private function reP() : void
      {
         var _loc1_:int = 1;
         if(target.position.x < awayTarget.position.x)
         {
            _loc1_ = -1;
         }
         if(target.position.x - 50 <= target.screenRange.x)
         {
            _loc1_ = 1;
         }
         else if(target.position.x + 50 >= target.screenRange.x + target.screenRange.width)
         {
            _loc1_ = -1;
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
         target.setVelocity(target.userVo.walkSpeed * _loc1_,0,target.userVo.isPk);
      }
      
      override public function advanceTime(param1:Number) : void
      {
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
         super.destroy();
      }
   }
}

