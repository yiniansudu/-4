package modules.task.model
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.managers.LevelModelManager;
   import models.managers.ManModelManager;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.TaskVo;
   import models.vo.task.TaskInfoVo;
   import models.vo.task.TaskListVo;
   import modules.utils.Unify;
   
   public class TaskModelManager extends Singleton
   {
      
      private var _taskVos:Vector.<TaskVo>;
      
      private var _taskDic:Dictionary = new Dictionary();
      
      private var mainTaskDic:Dictionary = new Dictionary();
      
      private var branchTaskDic:Dictionary = new Dictionary();
      
      private var everydayTaskDic:Dictionary = new Dictionary();
      
      private var wantedTaskDic:Dictionary = new Dictionary();
      
      private var wantedTaskDicSY:Dictionary = new Dictionary();
      
      private var syTaskData:Object = {};
      
      private var _dayTaskVos:Vector.<TaskVo> = new Vector.<TaskVo>();
      
      private var _branchTaskVos:Vector.<TaskVo> = new Vector.<TaskVo>();
      
      private var wantedTask:Object;
      
      public function TaskModelManager()
      {
         super();
      }
      
      public static function getIns() : TaskModelManager
      {
         return Singleton.getIns(TaskModelManager);
      }
      
      public function get taskVos() : Vector.<TaskVo>
      {
         return _taskVos;
      }
      
      public function set taskVos(param1:Vector.<TaskVo>) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TaskVo = null;
         _taskVos = param1;
         _loc3_ = 0;
         while(_loc3_ < _taskVos.length)
         {
            _loc2_ = _taskVos[_loc3_];
            _taskDic[_loc2_.id] = _loc2_;
            if(_loc2_.taskClass == 0)
            {
               mainTaskDic[_loc2_.id] = _loc2_;
            }
            else if(_loc2_.taskClass == 1)
            {
               branchTaskDic[_loc2_.id] = _loc2_;
            }
            else if(_loc2_.taskClass == 2)
            {
               everydayTaskDic[_loc2_.id] = _loc2_;
            }
            else if(_loc2_.taskClass == 3)
            {
               wantedTaskDic[_loc2_.id] = _loc2_;
            }
            else if(_loc2_.taskClass == 4)
            {
               wantedTaskDicSY[_loc2_.id] = _loc2_;
            }
            _loc3_++;
         }
      }
      
      public function getTaskVoById(param1:int) : TaskVo
      {
         return _taskDic[param1];
      }
      
      public function getTaskConfigVoById(param1:int) : TaskVo
      {
         var _loc3_:int = 0;
         var _loc2_:TaskVo = null;
         _loc3_ = 0;
         while(_loc3_ < _taskVos.length)
         {
            _loc2_ = _taskVos[_loc3_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc3_++;
         }
         return null;
      }
      
      public function getCurrentPageVector(param1:Vector.<TaskVo>, param2:int, param3:int) : Vector.<TaskVo>
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:Vector.<TaskVo> = new Vector.<TaskVo>();
         _loc5_ = 0;
         while(_loc5_ < param2)
         {
            _loc4_ = _loc5_ + param3 * param2;
            if(_loc4_ < param1.length)
            {
               _loc6_.push(param1[_loc4_]);
            }
            _loc5_++;
         }
         return _loc6_;
      }
      
      public function getMainTaskVos() : Vector.<TaskVo>
      {
         var _loc4_:int = 0;
         var _loc2_:TaskVo = null;
         var _loc1_:Vector.<TaskVo> = new Vector.<TaskVo>();
         var _loc3_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.taskInfoVos.length)
         {
            _loc2_ = mainTaskDic[_loc3_.taskInfoVos[_loc4_].taskId];
            if(_loc2_)
            {
               _loc1_.push(_loc2_);
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function getBranchTaskVos() : Vector.<TaskVo>
      {
         var _loc1_:TaskVo = null;
         var _loc5_:int = 0;
         var _loc4_:TaskInfoVo = null;
         _branchTaskVos.length = 0;
         var _loc3_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         var _loc2_:int = UserModelManager.getIns().getCurretPlayerInfo().p1.level;
         for(var _loc6_ in branchTaskDic)
         {
            _loc1_ = branchTaskDic[_loc6_];
            if(_loc3_.getTaskOldById(_loc1_.id) == null)
            {
               if(_loc2_ >= _loc1_.level)
               {
                  if(_loc1_.preTaskId == -1 || _loc3_.getTaskOldById(_loc1_.preTaskId))
                  {
                     _branchTaskVos.push(_loc1_);
                  }
               }
            }
         }
         _loc5_ = 0;
         while(_loc5_ < _loc3_.taskInfoVos.length)
         {
            _loc4_ = _loc3_.taskInfoVos[_loc5_];
            updateTaskVoState(_loc4_);
            _loc5_++;
         }
         this.taskSort(_branchTaskVos);
         return _branchTaskVos;
      }
      
      public function get branchTaskVos() : Vector.<TaskVo>
      {
         return _branchTaskVos;
      }
      
      public function isMainTaskById(param1:int) : Boolean
      {
         return mainTaskDic[param1] != null;
      }
      
      public function getWantedTaskVos() : Vector.<TaskVo>
      {
         var _loc4_:int = 0;
         var _loc2_:TaskVo = null;
         var _loc1_:Vector.<TaskVo> = new Vector.<TaskVo>();
         var _loc3_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.taskInfoVos.length)
         {
            _loc2_ = wantedTaskDic[_loc3_.taskInfoVos[_loc4_].taskId];
            if(_loc2_)
            {
               _loc1_.push(_loc2_);
            }
            _loc2_ = wantedTaskDicSY[_loc3_.taskInfoVos[_loc4_].taskId];
            if(_loc2_)
            {
               _loc1_.push(_loc2_);
            }
            _loc4_++;
         }
         return _loc1_;
      }
      
      public function getDayTaskVos() : Vector.<TaskVo>
      {
         var _loc2_:TaskVo = null;
         var _loc5_:Boolean = false;
         var _loc4_:* = false;
         var _loc7_:* = false;
         var _loc1_:* = false;
         var _loc10_:* = false;
         var _loc3_:TaskInfoVo = null;
         var _loc9_:int = 0;
         var _loc8_:TaskInfoVo = null;
         _dayTaskVos.length = 0;
         var _loc6_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         for(var _loc11_ in everydayTaskDic)
         {
            _loc2_ = everydayTaskDic[_loc11_];
            if(_loc2_)
            {
               _loc5_ = checkPerDungeon(_loc2_.perDungeonId);
               _loc4_ = UserModelManager.getIns().getCurretPlayerInfo().p1.level >= _loc2_.level;
               _loc7_ = _loc6_.getTaskOldById(_loc2_.preTaskId) != null;
               _loc1_ = _loc6_.getTaskDayById(_loc2_.id) != null;
               _loc10_ = !_loc2_.isClose;
               if(_loc2_.isClose)
               {
                  _loc3_ = _loc6_.getTaskInfoById(_loc2_.id);
                  if(_loc3_)
                  {
                     _loc10_ = true;
                  }
               }
               if(_loc5_ && _loc4_ && _loc7_ && !_loc1_ && _loc10_)
               {
                  _dayTaskVos.push(_loc2_);
               }
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _loc6_.taskInfoVos.length)
         {
            _loc8_ = _loc6_.taskInfoVos[_loc9_];
            updateTaskVoState(_loc8_);
            _loc9_++;
         }
         this.taskSort(_dayTaskVos);
         return _dayTaskVos;
      }
      
      public function checkPerDungeon(param1:String) : Boolean
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:Array = param1.split(";");
         var _loc3_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = int(_loc4_[_loc5_]);
            if(_loc2_ > 0 && LevelModelManager.getIns().getLevelByID(_loc2_).passNum > 0)
            {
               _loc3_++;
            }
            _loc5_++;
         }
         Unify.log(_loc4_,_loc3_);
         return _loc3_ == _loc4_.length;
      }
      
      public function resetDayTask() : void
      {
         var _loc1_:TaskVo = null;
         var _loc2_:TaskListVo = null;
         var _loc3_:int = 0;
         for(var _loc4_ in everydayTaskDic)
         {
            _loc1_ = everydayTaskDic[_loc4_];
            _loc1_.taskState = -1;
            _loc2_ = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
            _loc3_ = 0;
            while(_loc3_ < _loc2_.taskInfoVos.length)
            {
               if(_loc1_.id == _loc2_.taskInfoVos[_loc3_].taskId)
               {
                  _loc2_.remove(_loc1_.id);
               }
               _loc3_++;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc2_.taskOldVos.length)
            {
               if(_loc1_.id == _loc2_.taskOldVos[_loc3_].taskId)
               {
                  _loc2_.removeTaskDayById(_loc1_.id);
               }
               _loc3_++;
            }
            _loc3_ = 0;
            while(_loc3_ < _loc2_.taskDayVos.length)
            {
               if(_loc1_.id == _loc2_.taskDayVos[_loc3_].taskId)
               {
                  _loc2_.removeTaskDayById(_loc1_.id);
               }
               _loc3_++;
            }
         }
      }
      
      public function get dayTaskVos() : Vector.<TaskVo>
      {
         return _dayTaskVos;
      }
      
      public function updateTaskVoState(param1:Object) : TaskVo
      {
         var _loc3_:int = 0;
         var _loc2_:TaskVo = null;
         if(isTaskEveryDayById(param1.taskId))
         {
            _loc3_ = 0;
            while(_loc3_ < _dayTaskVos.length)
            {
               _loc2_ = _dayTaskVos[_loc3_];
               if(param1.taskId == _loc2_.id)
               {
                  _loc2_.taskState = param1.taskState;
                  return _loc2_;
               }
               _loc3_++;
            }
         }
         else if(isTaskBranchById(param1.taskId))
         {
            _loc3_ = 0;
            while(_loc3_ < _branchTaskVos.length)
            {
               _loc2_ = _branchTaskVos[_loc3_];
               if(param1.taskId == _loc2_.id)
               {
                  _loc2_.taskState = param1.taskState;
                  return _loc2_;
               }
               _loc3_++;
            }
         }
         return null;
      }
      
      public function removeTaskInfoVoById(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:TaskVo = null;
         var _loc3_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         if(isTaskEveryDayById(param1))
         {
            _loc3_.addDay({
               "taskId":param1,
               "num":1
            });
            _loc4_ = 0;
            while(_loc4_ < _dayTaskVos.length)
            {
               _loc2_ = _dayTaskVos[_loc4_];
               if(param1 == _loc2_.id)
               {
                  _dayTaskVos.splice(_loc4_,1);
                  return;
               }
               _loc4_++;
            }
         }
         else if(isTaskBranchById(param1))
         {
            _loc3_.addOld({
               "taskId":param1,
               "num":1
            });
            _loc4_ = 0;
            while(_loc4_ < _branchTaskVos.length)
            {
               _loc2_ = _branchTaskVos[_loc4_];
               if(param1 == _loc2_.id)
               {
                  _branchTaskVos.splice(_loc4_,1);
                  return;
               }
               _loc4_++;
            }
         }
         else if(isTaskMainById(param1))
         {
            _loc3_.addOld({
               "taskId":param1,
               "num":1
            });
         }
      }
      
      public function getTaskInfoVoById(param1:int) : TaskInfoVo
      {
         var _loc3_:int = 0;
         var _loc2_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.taskInfoVos.length)
         {
            if(_loc2_.taskInfoVos[_loc3_].taskId == param1)
            {
               return _loc2_.taskInfoVos[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      public function isTaskEveryDayById(param1:int) : Boolean
      {
         var _loc2_:TaskVo = _taskDic[param1];
         if(_loc2_.taskClass == 2)
         {
            return true;
         }
         return false;
      }
      
      public function isTaskBranchById(param1:int) : Boolean
      {
         var _loc2_:TaskVo = _taskDic[param1];
         if(_loc2_.taskClass == 1)
         {
            return true;
         }
         return false;
      }
      
      public function isTaskMainById(param1:int) : Boolean
      {
         var _loc2_:TaskVo = _taskDic[param1];
         if(_loc2_.taskClass == 0)
         {
            return true;
         }
         return false;
      }
      
      public function taskIdIsPass(param1:int) : Boolean
      {
         var _loc2_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         return _loc2_.getTaskOldById(param1) == null ? false : true;
      }
      
      public function getTaskHasPass1(param1:int) : Boolean
      {
         var _loc2_:TaskListVo = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
         return _loc2_.getTaskHasPass1(param1);
      }
      
      public function getKillListString(param1:String, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : String
      {
         if(param3 == 8)
         {
            param1 += ItemVoManager.getIns().getLevelById(param2).name + "(" + param6 + "/" + param7 + ")、";
         }
         else if(param3 == 9)
         {
            param1 += ManModelManager.getIns().getManById(param2,"monster").name;
            if(param4 == param5 - 1)
            {
               param1 += "(" + param6 + "/" + param7 + ")、";
            }
            else
            {
               param1 += "或";
            }
         }
         else if(param3 == 10)
         {
            param1 += ItemVoManager.getIns().getLevelById(param2).name;
            if(param4 == param5 - 1)
            {
               param1 += "(" + param6 + "/" + param7 + ")、";
            }
            else
            {
               param1 += "或";
            }
         }
         else
         {
            param1 += ManModelManager.getIns().getManById(param2,"monster").name + "(" + param6 + "/" + param7 + ")、";
         }
         return param1;
      }
      
      public function taskSort(param1:Vector.<TaskVo>) : void
      {
         var taskVo:TaskVo;
         var taskInfoVo:TaskInfoVo;
         var taskVos:Vector.<TaskVo> = param1;
         var i:int = 0;
         while(i < taskVos.length)
         {
            taskVo = taskVos[i];
            taskVo.order2 = taskVo.order;
            taskInfoVo = TaskModelManager.getIns().getTaskInfoVoById(taskVo.id);
            if(taskInfoVo)
            {
               if(taskInfoVo.taskState == 0)
               {
                  taskVo.order2 = 1;
               }
               else if(taskInfoVo.taskState == 1)
               {
                  taskVo.order2 = 0;
               }
            }
            i++;
         }
         taskVos.sort(function(param1:TaskVo, param2:TaskVo):int
         {
            return param1.order2 - param2.order2;
         });
      }
      
      public function setWantedTask(param1:Object) : void
      {
         wantedTask = param1;
      }
      
      public function updateDoubleReward(param1:*) : void
      {
         wantedTask.doubleReward = param1 || [];
      }
      
      public function isDoubleReward(param1:int) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = wantedTask.doubleReward || [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function get moduleNotice() : Object
      {
         return UserModelManager.getIns().getCurretPlayerInfo().taskListVo.moduleNotice;
      }
      
      public function updateModuleNotice(param1:Object) : void
      {
         var _loc2_:TaskInfoVo = TaskModelManager.getIns().getModuleNoticeData(param1.taskId) as TaskInfoVo;
         if(_loc2_)
         {
            _loc2_.taskState = 1;
         }
      }
      
      public function getModuleNoticeData(param1:int) : TaskInfoVo
      {
         return moduleNotice[param1];
      }
   }
}

