package modules.timeBoat.model
{
   import com.game.utils.Singleton;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TimeGiftVo;
   import models.vo.module.TimeRepeatVo;
   import modules.task.model.TaskModelManager;
   
   public class TimeBoatModelManager extends Singleton
   {
      
      private var _timeRepeatVos:Vector.<TimeRepeatVo>;
      
      public var timeGiftVo:TimeGiftVo;
      
      public var timeBoatVo:TimeBoatVo;
      
      public function TimeBoatModelManager()
      {
         super();
      }
      
      public static function getIns() : TimeBoatModelManager
      {
         return Singleton.getIns(TimeBoatModelManager);
      }
      
      public function init() : void
      {
         var _loc6_:int = 0;
         var _loc5_:TimeRepeatVo = null;
         var _loc3_:TimeGiftVo = null;
         _timeRepeatVos = new Vector.<TimeRepeatVo>();
         var _loc4_:Vector.<TimeRepeatVo> = ItemVoManager.getIns().timeRepeatVos;
         var _loc1_:int = UserModelManager.getIns().getCurretPlayerInfo().p1.level;
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc5_ = _loc4_[_loc6_];
            if(_loc1_ >= _loc5_.level)
            {
               _timeRepeatVos.push(_loc5_);
            }
            _loc6_++;
         }
         var _loc2_:Vector.<TimeGiftVo> = ItemVoManager.getIns().timeGiftVos;
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc6_];
            if(_loc1_ == _loc3_.id)
            {
               timeGiftVo = _loc3_;
               break;
            }
            _loc6_++;
         }
      }
      
      public function getTimeRepeatVoById(param1:int) : TimeRepeatVo
      {
         var _loc4_:int = 0;
         var _loc3_:TimeRepeatVo = null;
         var _loc2_:Vector.<TimeRepeatVo> = ItemVoManager.getIns().timeRepeatVos;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_[_loc4_];
            if(_loc3_.id == param1)
            {
               return _loc3_;
            }
            _loc4_++;
         }
         return null;
      }
      
      public function setData(param1:Object) : void
      {
         timeBoatVo = new TimeBoatVo();
         timeBoatVo.buildFromObject(param1);
      }
      
      public function get timeRepeatVos() : Vector.<TimeRepeatVo>
      {
         return _timeRepeatVos;
      }
      
      public function resetNum(param1:int) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc2_:LevelConfigVO = null;
         var _loc5_:TimeRepeatVo = getTimeRepeatVoById(param1);
         if(_loc5_.type == 1)
         {
            _loc3_ = _loc5_.dungeonId.split(";");
            _loc4_ = 0;
            while(_loc4_ < _loc3_.length)
            {
               _loc2_ = LevelModelManager.getIns().getLevelByID(int(_loc3_[_loc4_]));
               _loc2_.dailyCount = 0;
               _loc4_++;
            }
         }
         else if(_loc5_.type == 2)
         {
            TaskModelManager.getIns().resetDayTask();
            UserModelManager.getIns().getCurretPlayerInfo().taskListVo.dailyTasksNum = 0;
         }
      }
   }
}

