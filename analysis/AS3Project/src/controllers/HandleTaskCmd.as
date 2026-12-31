package controllers
{
   import models.constants.Const;
   import models.managers.NewGuidManager;
   import models.managers.RecordNewManager;
   import models.vo.PlayerInfoVO;
   import models.vo.RequestVO;
   import models.vo.module.TaskVo;
   import models.vo.task.TaskInfoVo;
   import models.vo.task.TaskListVo;
   import models.vo.task.TaskOldVo;
   import modules.task.model.TaskModelManager;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HandleTaskCmd extends SimpleCommand
   {
      
      private var p:PlayerInfoVO;
      
      public function HandleTaskCmd()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:TaskVo = null;
         var _loc5_:Boolean = false;
         var _loc13_:TaskInfoVo = null;
         var _loc12_:TaskOldVo = null;
         var _loc10_:int = 0;
         var _loc7_:RequestVO = null;
         var _loc14_:Boolean = false;
         var _loc11_:Boolean = false;
         Const.CMD_HANDLE_TASK;
         p = param1.getBody() as PlayerInfoVO;
         if(RecordNewManager.getIns().task == null)
         {
            return;
         }
         var record:Object = RecordNewManager.getIns().task;
         var save:Object = LocalServerMethod.curSave;
         LocalServerCopyHandler.normalizeMainTasks(record.curTasks,record.oldTasks);
         if(save && save.curTasks !== record.curTasks)
         {
            LocalServerCopyHandler.normalizeMainTasks(save.curTasks,save.oldTasks);
         }
         p.taskListVo = new TaskListVo();
         p.taskListVo.dailyTasksNum = RecordNewManager.getIns().task.dailyTasksNum;
         p.taskListVo.buildFromObject(RecordNewManager.getIns().task.curTasks);
         p.taskListVo.buildFromOldTask(RecordNewManager.getIns().task.oldTasks);
         p.taskListVo.buildFromDailyTask(RecordNewManager.getIns().task.dailyTasks);
         p.taskListVo.buildFromModuleNotice(RecordNewManager.getIns().task.moduleNoticeTask);
         RecordNewManager.getIns().removeTask();
         var _loc3_:Vector.<TaskInfoVo> = p.taskListVo.taskInfoVos;
         var _loc2_:Vector.<TaskOldVo> = p.taskListVo.taskOldVos;
         var _loc4_:Vector.<TaskVo> = TaskModelManager.getIns().taskVos;
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc13_ = _loc3_[_loc8_];
            if(getTaskVoById(_loc13_.taskId) == null)
            {
               return;
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc3_.length)
         {
            _loc13_ = _loc3_[_loc8_];
            if(_loc13_.taskConfigVo.taskClass == 0)
            {
               _loc5_ = true;
               if(_loc13_.taskState == 1)
               {
                  facade.sendNotification(Const.ADD_BUTTON_LIGHT,"task");
                  break;
               }
            }
            _loc8_++;
         }
         if(_loc5_ == false)
         {
            _loc8_ = 0;
            while(_loc8_ < _loc2_.length)
            {
               _loc12_ = _loc2_[_loc8_];
               if(_loc12_.taskConfigVo.taskClass == 0)
               {
                  _loc10_ = _loc12_.taskConfigVo.nextTaskId;
                  if(isTaskOld(_loc10_) == false)
                  {
                     if(_loc10_ > 0 && getTaskVoById(_loc10_))
                     {
                        p.taskListVo.pendingSuccessor = _loc10_;
                        _loc7_ = new RequestVO("scene.taskHandler.startTask",{"taskId":_loc10_},backFunStartTask);
                        facade.sendNotification("cmdRequestServer",_loc7_);
                     }
                     break;
                  }
               }
               _loc8_++;
            }
         }
         if(_loc3_.length == 0 && _loc2_.length == 0)
         {
            _loc7_ = new RequestVO("scene.taskHandler.startTask",{"taskId":1},backFunStartTask);
            facade.sendNotification("cmdRequestServer",_loc7_);
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc9_ = _loc4_[_loc8_];
            if(_loc9_.id < 10000)
            {
               if(!isTaskOld(_loc9_.id) && !isTaskInfo(_loc9_.id))
               {
                  if(isTaskOld(_loc9_.preTaskId) && (isTaskOld(_loc9_.nextTaskId) || isTaskInfo(_loc9_.nextTaskId)))
                  {
                     _loc7_ = new RequestVO("scene.taskHandler.startTask",{"taskId":_loc9_.id},backFunStartTask);
                     facade.sendNotification("cmdRequestServer",_loc7_);
                  }
               }
            }
            _loc8_++;
         }
         _loc8_ = 0;
         while(_loc8_ < _loc4_.length)
         {
            _loc9_ = _loc4_[_loc8_];
            if(_loc9_.id > 10000)
            {
               if(_loc9_.taskClass == 1)
               {
                  if(_loc9_.preTaskId == -1)
                  {
                  }
                  if(isTaskOld(_loc9_.preTaskId) && isTaskOld(_loc9_.id) == false)
                  {
                  }
                  if(isTaskOld(_loc9_.id) == false)
                  {
                     if(isTaskOld(_loc9_.preTaskId) && (isTaskOld(_loc9_.nextTaskId) || isTaskInfo(_loc9_.nextTaskId)))
                     {
                     }
                  }
               }
            }
            _loc8_++;
         }
         facade.sendNotification("CHECK_MODULE_NOTICE");
         if(NewGuidManager.getIns().isVer2)
         {
            NewGuidManager.getIns().enterByHandTask();
         }
         else if(NewGuidManager.getIns().getContinue2())
         {
            NewGuidManager.getIns().show(2);
         }
      }
      
      private function getTaskVoById(param1:int) : TaskVo
      {
         return TaskModelManager.getIns().getTaskVoById(param1);
      }
      
      private function backFunStartTask(param1:Object) : void
      {
         var task:Object = param1["taskData"][0];
         pushTaskInfo(task);
         var list:TaskListVo = p.taskListVo;
         if(list.pendingSuccessor == task.taskId)
         {
            list.pendingSuccessor = 0;
            if(list.refreshSuccessor)
            {
               list.refreshSuccessor = false;
               facade.sendNotification("REFRESH_TASK",0);
            }
         }
      }
      
      private function pushTaskInfo(param1:Object) : void
      {
         p.taskListVo.add(param1);
      }
      
      private function isTaskOld(param1:int) : Boolean
      {
         return p.taskListVo.getTaskOldById(param1) != null;
      }
      
      private function isTaskInfo(param1:int) : Boolean
      {
         return p.taskListVo.getTaskInfoById(param1) != null;
      }
   }
}

