package modules.dailyTask.model
{
   import com.game.utils.VoBasic;
   
   public class DailyTaskDataVo extends VoBasic
   {
      
      public var progress:Number;
      
      public var status:Number;
      
      public var taskId:Number;
      
      public function DailyTaskDataVo()
      {
         super();
      }
   }
}

