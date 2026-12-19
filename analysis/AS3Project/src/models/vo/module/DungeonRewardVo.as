package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class DungeonRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var activityId:int;
      
      public var dungeonId:int;
      
      public var rewardId:int;
      
      public function DungeonRewardVo()
      {
         super();
      }
   }
}

