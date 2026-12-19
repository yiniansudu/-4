package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TeamHorseHelpVo extends VoBasic
   {
      
      public var id:Number;
      
      public var showItemId:String;
      
      public var teamHorseId:String;
      
      public var openTime:String;
      
      public var closeTime:String;
      
      public var week:String;
      
      public var ticket:Number;
      
      public var weekRewardNum:Number;
      
      public var minMember:Number;
      
      public var maxMember:Number;
      
      public function TeamHorseHelpVo()
      {
         super();
      }
   }
}

