package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class DungeonTreasureVo extends VoBasic
   {
      
      public var id:Number;
      
      public var activityId:Number;
      
      public var resetType:Number;
      
      public var resetNum:Number;
      
      public var rewardId:Number;
      
      public var roleLevel:Number;
      
      public var openDungeonId:Number;
      
      public var challengeAgainPointTicket:Number;
      
      public var dungeonId:Number;
      
      public var emptyBagNum:Number;
      
      public var tip:String;
      
      public function DungeonTreasureVo()
      {
         super();
      }
   }
}

