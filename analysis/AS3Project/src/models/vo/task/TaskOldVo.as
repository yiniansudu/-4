package models.vo.task
{
   import com.game.utils.VoBasic;
   import models.vo.module.TaskVo;
   import modules.task.model.TaskModelManager;
   
   public class TaskOldVo extends VoBasic
   {
      
      public var taskId:int;
      
      public var num:int;
      
      private var _taskConfigVo:TaskVo;
      
      public function TaskOldVo()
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
         _taskConfigVo = TaskModelManager.getIns().getTaskVoById(taskId).cloneTaskVo();
      }
   }
}

