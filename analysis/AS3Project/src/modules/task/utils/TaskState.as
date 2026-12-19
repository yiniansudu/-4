package modules.task.utils
{
   public class TaskState
   {
      
      public static const COMPLETED:int = 2;
      
      public static const COMPLETED_NOT_DELIVERY:int = 1;
      
      public static const NOT_COMPLETED:int = 0;
      
      public static const NOT_START:int = -1;
      
      public static const REMOVE_TAKE:int = -2;
      
      public function TaskState()
      {
         super();
      }
   }
}

