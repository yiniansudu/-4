package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class AchievementVo extends VoBasic
   {
      
      public var id:int;
      
      public var headline:String;
      
      public var describe:String;
      
      public var name:String;
      
      public var label:int;
      
      public var type:int;
      
      public var attributeT1:String;
      
      public var attributeV1:String;
      
      public var attributeT2:String;
      
      public var attributeV2:String;
      
      public var achievementPoints:int;
      
      public var perAchievementId:int;
      
      public var isComplete:int = 0;
      
      public var achievementId:int = 0;
      
      public function AchievementVo()
      {
         super();
      }
   }
}

