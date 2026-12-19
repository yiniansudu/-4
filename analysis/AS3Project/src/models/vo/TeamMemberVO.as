package models.vo
{
   import com.game.utils.VoBasic;
   
   public class TeamMemberVO extends VoBasic
   {
      
      public var level:int;
      
      public var playerId:Number;
      
      public var name:String;
      
      public var playerInfo:Object;
      
      private var charID:int;
      
      public var isCaptain:Boolean;
      
      public var roomId:String;
      
      public function TeamMemberVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         this.level = param1.playerInfo.level;
         this.name = param1.playerInfo.name;
         this.charID = param1.playerInfo.charID;
         this.playerInfo = param1.playerInfo;
      }
   }
}

