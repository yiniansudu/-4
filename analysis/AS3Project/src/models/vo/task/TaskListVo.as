package models.vo.task
{
   import com.game.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class TaskListVo extends VoBasic
   {
      
      private var _taskInfoVos:Vector.<TaskInfoVo> = new Vector.<TaskInfoVo>();
      
      private var _taskOldVos:Vector.<TaskOldVo> = new Vector.<TaskOldVo>();
      
      private var _taskDayVos:Vector.<TaskOldVo> = new Vector.<TaskOldVo>();
      
      private var _taskOldDic:Dictionary = new Dictionary();
      
      private var _taskInfoDic:Dictionary = new Dictionary();
      
      private var _taskDayDic:Dictionary = new Dictionary();
      
      public var moduleNotice:Object = {};
      
      public var dailyTasksNum:int = 0;

      // History recovery may already have queued the same successor before
      // the reward callback. Keep this state local to the current player list.
      public var pendingSuccessor:int = 0;
      public var refreshSuccessor:Boolean = false;
      
      public function TaskListVo()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Array = param1 as Array;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            add(_loc2_);
            _loc3_++;
         }
      }
      
      public function buildFromOldTask(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Array = param1 as Array;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            addOld(_loc2_);
            _loc3_++;
         }
      }
      
      public function buildFromDailyTask(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Object = null;
         if(param1 == null)
         {
            return;
         }
         var _loc4_:Array = param1 as Array;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            addDay(_loc2_);
            _loc3_++;
         }
      }
      
      public function buildFromModuleNotice(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:TaskInfoVo = null;
         if(param1 == null)
         {
            return;
         }
         for(var _loc4_:String in param1)
         {
            _loc2_ = param1[_loc4_];
            _loc3_ = new TaskInfoVo();
            _loc3_.buildFromObject(_loc2_);
            moduleNotice[_loc3_.taskId] = _loc3_;
         }
      }
      
      public function addOld(param1:Object) : void
      {
         var _loc2_:TaskOldVo = new TaskOldVo();
         _loc2_.buildFromObject(param1);
         _taskOldVos.push(_loc2_);
         _taskOldDic[_loc2_.taskId] = _loc2_;
      }
      
      public function addDay(param1:Object) : void
      {
         var _loc2_:TaskOldVo = new TaskOldVo();
         _loc2_.buildFromObject(param1);
         _taskDayVos.push(_loc2_);
         _taskDayDic[_loc2_.taskId] = _loc2_;
      }
      
      public function add(param1:Object) : void
      {
         var _loc2_:TaskInfoVo = new TaskInfoVo();
         _loc2_.buildFromObject(param1);
         _loc2_.taskDataVo = new TaskDataVo();
         _loc2_.taskDataVo.buildFromObject(param1.taskData);
         _loc2_.updateTaskData();
         if(_taskInfoDic[_loc2_.taskId] && _loc2_.taskConfigVo && _loc2_.taskConfigVo.taskClass == 0
            && !_loc2_.taskConfigVo.isRepeat)
         {
            return;
         }
         _taskInfoVos.push(_loc2_);
         _taskInfoDic[_loc2_.taskId] = _loc2_;
      }
      
      public function update(param1:Object) : void
      {
         var _loc3_:Object = null;
         for(var _loc2_:String in param1)
         {
            _loc3_ = param1[_loc2_];
            for each(var _loc4_:TaskInfoVo in taskInfoVos)
            {
               if(_loc4_.taskId == _loc3_.taskId)
               {
                  _loc4_.taskDataVo.buildFromObject(_loc3_.taskData);
                  _loc4_.updateTaskData();
               }
            }
         }
      }
      
      public function remove(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TaskInfoVo = null;
         _loc3_ = 0;
         while(_loc3_ < taskInfoVos.length)
         {
            _loc2_ = taskInfoVos[_loc3_];
            if(_loc2_.taskId == param1)
            {
               delete _taskInfoDic[param1];
               taskInfoVos.splice(_loc3_,1);
               return;
            }
            _loc3_++;
         }
      }
      
      public function complete(param1:int) : void
      {
         for each(var _loc2_:TaskInfoVo in taskInfoVos)
         {
            if(_loc2_.taskId == param1)
            {
               _loc2_.taskState = 1;
            }
         }
      }
      
      public function get taskInfoVos() : Vector.<TaskInfoVo>
      {
         return _taskInfoVos;
      }
      
      public function get taskOldVos() : Vector.<TaskOldVo>
      {
         return _taskOldVos;
      }
      
      public function get taskDayVos() : Vector.<TaskOldVo>
      {
         return _taskDayVos;
      }
      
      public function getTaskInfoById(param1:int) : TaskInfoVo
      {
         return _taskInfoDic[param1];
      }
      
      public function getTaskOldById(param1:int) : TaskOldVo
      {
         return _taskOldDic[param1];
      }
      
      public function getTaskDayById(param1:int) : TaskOldVo
      {
         return _taskDayDic[param1];
      }
      
      public function removeTaskDayById(param1:int) : void
      {
         delete _taskDayDic[param1];
      }
      
      public function getTaskHasPass1(param1:int) : Boolean
      {
         var _loc3_:TaskInfoVo = null;
         var _loc4_:Boolean = true;
         var _loc2_:TaskOldVo = getTaskOldById(param1);
         if(_loc2_ == null)
         {
            _loc4_ = false;
            _loc3_ = _taskInfoDic[param1];
            if(_loc3_ && _loc3_.taskDataVo.dungeonCnt > 0)
            {
               _loc4_ = true;
            }
            if(_loc3_)
            {
               if(_loc3_.taskConfigVo.taskType == 1)
               {
                  if(_loc3_.taskDataVo.mobKilled > 0)
                  {
                     _loc4_ = true;
                  }
               }
            }
         }
         return _loc4_;
      }
   }
}

