package models.ai.acs
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.man.ManEntity;
   import viewers.entitys.man.PlayerEntity;
   
   public class WalkAI extends AIBasic
   {
      
      private var _dir:int = 0;
      
      private var _to:Number = -1;
      
      public function WalkAI(param1:ManEntity, param2:int, param3:Number)
      {
         this._dir = param2;
         this._to = param3;
         super(param1);
      }
      
      override protected function init() : void
      {
         var _loc2_:int = 1;
         if(BattleModelManager.getIns().getRandom() < 0.5)
         {
            _loc2_ = -1;
         }
         if(target.position.x < target.screenRange.x + 50)
         {
            _loc2_ = 1;
         }
         else if(target.position.x + 50 > target.screenRange.x + target.screenRange.width)
         {
            _loc2_ = -1;
         }
         if(this._dir != 0)
         {
            _loc2_ = this._dir;
         }
         var _loc4_:Number = target.position.x + _loc2_ * 200;
         var _loc3_:Number = target.position.y;
         var _loc1_:Vector2D = new Vector2D(_loc4_,_loc3_);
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
            _loc2_ = 0;
         }
         target.setVelocity(target.userVo.walkSpeed * _loc2_,0,target.userVo.isPk);
         _totalTime = BattleModelManager.getIns().getRandom() * 2000 + 1000;
         super.init();
      }
      
      override public function advanceTime(param1:Number) : void
      {
         _nowTime += param1;
         if(_nowTime >= _totalTime && this._to != -1)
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

