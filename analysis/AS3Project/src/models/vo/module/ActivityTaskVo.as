package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ActivityTaskVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var activityId:Number;
      
      public var level:Number;
      
      public var taskClass:Number;
      
      public var resetType:Number;
      
      public var rewardType:Number;
      
      public var rewardId:Number;
      
      public var taskType:Number;
      
      public var targetId:String;
      
      public var targetNum:String;
      
      public function ActivityTaskVo()
      {
         super();
      }
   }
}

