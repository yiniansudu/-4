package models.vo.task
{
   import com.game.utils.VoBasic;
   import models.vo.module.TaskVo;
   import modules.task.model.TaskModelManager;
   
   public class TaskInfoVo extends VoBasic
   {
      
      public var taskDataVo:TaskDataVo;
      
      public var taskId:int;
      
      public var taskState:int;
      
      private var _taskConfigVo:TaskVo;
      
      public function TaskInfoVo()
      {
         super();
      }
      
      public function get taskConfigVo() : TaskVo
      {
         if(_taskConfigVo == null)
         {
            resetTaskConfigVo();
            return _taskConfigVo;
         }
         return _taskConfigVo;
      }
      
      public function resetTaskConfigVo() : void
      {
         _taskConfigVo = null;
         var _loc1_:TaskVo = TaskModelManager.getIns().getTaskVoById(taskId);
         if(_loc1_)
         {
            _taskConfigVo = _loc1_.cloneTaskVo();
         }
      }
      
      public function updateTaskData() : void
      {
         if(taskConfigVo && taskConfigVo.targetIdList != null && taskConfigVo.targetIdList.length > 2)
         {
            LocalHold.showMsg("新任务taskDataVo.setKillListString(taskConfigVo)");
            return;
         }
      }
   }
}

