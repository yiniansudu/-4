package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class PanTaoHelpVo extends VoBasic
   {
      
      public var id:Number;
      
      public var dungeonId:Array;
      
      public var rewardNumTicket:Number;
      
      public var itemId:Array;
      
      public var activityId:Array;
      
      public var dailyCountMax:Number;
      
      public var dungeonTimeLimit:Number;
      
      public var rewardId:String;
      
      public function PanTaoHelpVo()
      {
         super();
      }
   }
}

