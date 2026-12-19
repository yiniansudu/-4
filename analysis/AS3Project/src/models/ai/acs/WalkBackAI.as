package models.ai.acs
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   import viewers.entitys.man.enemys.E3678;
   import viewers.entitys.man.enemys.E3788;
   
   public class WalkBackAI extends AIBasic
   {
      
      private var pos:Vector2D;
      
      private var me:ManEntity;
      
      private var seekTarget:ManEntity;
      
      private var timearr:Array;
      
      public function WalkBackAI(param1:ManEntity, param2:Array)
      {
         this.timearr = param2;
         super(param1);
      }
      
      override protected function init() : void
      {
         if(this.timearr && this.timearr.length > 0)
         {
            _totalTime = this.timearr[0];
            if(timearr.length > 1)
            {
               _totalTime = int(timearr[0]) + BattleModelManager.getIns().getRandom() * (int(timearr[1]) - int(timearr[0]));
            }
         }
         else
         {
            _totalTime = 0;
         }
         reVel(target.direction);
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(target.isDie || target.deleted)
         {
            destroy();
            return;
         }
         _nowTime += param1;
         super.advanceTime(param1);
         if(_totalTime > 0)
         {
            if(_nowTime >= _totalTime)
            {
               destroy();
               return;
            }
         }
         var _loc2_:int = 15;
         if(int(this.target.position.x) >= this.target.screenRange.x + this.target.screenRange.width - target.bodyAABB.width / 2 - _loc2_ || this.target.enterEdge && this.target.position.x > this.target.screenRange.x + this.target.screenRange.width / 2)
         {
            reVel(-1);
         }
         else if(int(this.target.position.x) <= this.target.screenRange.x + target.bodyAABB.width / 2 + _loc2_ || this.target.enterEdge && this.target.position.x < this.target.screenRange.x + this.target.screenRange.width / 2)
         {
            reVel(1);
         }
         if(this.target && (this.target is E3678 || this.target is E3788))
         {
            if(this.target.enterEdge)
            {
               if(this.target.direction == 1)
               {
                  reVel(-1);
               }
               else
               {
                  reVel(1);
               }
               this.target.setEnterEdge(false);
            }
         }
      }
      
      private function reVel(param1:int) : void
      {
         target.toWalk();
         if(!target.getCanMove() || PlayerEntity(target).buff_yuan_xian)
         {
            target.setVelocity(0,0);
         }
         else
         {
            target.setVelocity(target.userVo.walkSpeed * param1,0);
         }
      }
   }
}

