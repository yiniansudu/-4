package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ChunjieVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var day:String;
      
      public var rewardId:String;
      
      public var itemId:String;
      
      public var signInTotal:String;
      
      public var signInReward:String;
      
      public var name:String;
      
      public var activeId:int;
      
      public var days:Array;
      
      public var rewardIds:Array;
      
      public var itemIds:Array;
      
      public var signInTotals:Array;
      
      public var signInRewards:Array;
      
      public function ChunjieVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         days = day.split(";");
         rewardIds = rewardId.split(";");
         itemIds = itemId.split(";");
         signInTotals = signInTotal.split(";");
         signInRewards = signInReward.split(";");
      }
   }
}

