package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class CloudLadderHelpVo extends VoBasic
   {
      
      public var cloudLadder:String;
      
      public var id:Number;
      
      public var dayFreeCount:Number;
      
      public var maxCount:Number;
      
      public var assignPointTicket:Number;
      
      public var rewardId:String;
      
      public var activityId:Number;
      
      public var challengeAgainTicket:Number;
      
      public var type:String = "spring";
      
      public function CloudLadderHelpVo()
      {
         super();
      }
   }
}

