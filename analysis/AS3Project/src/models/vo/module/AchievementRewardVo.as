package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class AchievementRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var labeltype:String;
      
      public var name:String;
      
      public var achievementPoints:int;
      
      public var rewardID:int;
      
      public var isOpen:int;
      
      public function AchievementRewardVo()
      {
         super();
      }
   }
}

