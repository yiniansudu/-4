package models.ai.acs
{
   import com.game.utils.Vector2D;
   import models.managers.BattleModelManager;
   import viewers.entitys.Entity;
   import viewers.entitys.man.ManEntity;
   
   public class FollowAI extends WalkToAI
   {
      
      private var _parentEid:Number;
      
      public function FollowAI(param1:ManEntity, param2:Vector2D, param3:Number)
      {
         _parentEid = param3;
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         var _loc1_:Vector2D = null;
         var _loc2_:Entity = null;
         if(_parentEid > 0)
         {
            _loc1_ = this.me.position.clone();
            _loc2_ = BattleModelManager.getIns().getPlayerByEntityId(_parentEid);
            if(_loc2_)
            {
               _loc1_ = _loc2_.position.clone();
            }
            if(_loc1_.x <= BattleModelManager.getIns().viewPort.x + 50)
            {
               _loc1_.x = BattleModelManager.getIns().viewPort.x + 50;
            }
            else if(_loc1_.x >= BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50)
            {
               _loc1_.x = BattleModelManager.getIns().viewPort.x + BattleModelManager.getIns().viewPort.width - 50;
            }
            this.pos = _loc1_;
         }
         super.init();
         _totalTime = 5500;
      }
      
      override public function advanceTime(param1:Number) : void
      {
         if(_nowTime >= _totalTime)
         {
            _nowTime -= _totalTime;
            init();
         }
         super.advanceTime(param1);
      }
   }
}

