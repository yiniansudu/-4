package viewers.entitys.others
{
   import com.game.engine.tile.model.ObjectVO;
   import com.game.engine.utils.Timer;
   import models.managers.BattleModelManager;
   import viewers.component.Trigger;
   import viewers.container.BattleMap;
   import viewers.entitys.Entity;
   
   public class FactoryEntity extends Trigger
   {
      
      private var _timer:Timer;
      
      private var _totalNum:int = 999;
      
      private var _nowNum:int = 0;
      
      public function FactoryEntity()
      {
         super();
      }
      
      override public function trigger(param1:Entity) : void
      {
         attack();
         if(properties.properties.hasOwnProperty("intervalTime"))
         {
            _timer = new Timer(attack,properties.properties.intervalTime,0);
            _timer.start();
         }
         if(properties.properties.hasOwnProperty("numChildren"))
         {
            _totalNum = properties.properties.numChildren;
         }
      }
      
      override public function destory() : void
      {
         if(_timer)
         {
            _timer.destroy();
         }
         _timer = null;
         super.destory();
      }
      
      override public function attack(param1:int = 41) : void
      {
         if(_nowNum >= _totalNum)
         {
            return;
         }
         if(deleted)
         {
            return;
         }
         if(BattleMap.Ins && BattleMap.Ins.isComplete)
         {
            return;
         }
         if(BattleModelManager.getIns().nowScreen > properties.properties.screenV)
         {
            return;
         }
         var _loc2_:ObjectVO = BattleMap.Ins.map.getVOBy(properties.properties.triggerFID);
         BattleMap.Ins.map.createEntityByObjeVO(_loc2_);
         _nowNum = _nowNum + 1;
         if(_nowNum >= _totalNum)
         {
            if(_timer)
            {
               _timer.destroy();
            }
         }
      }
      
      override public function getNeedBody() : Boolean
      {
         return false;
      }
   }
}

