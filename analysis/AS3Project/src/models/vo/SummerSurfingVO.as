package models.vo
{
   import com.game.utils.VoBasic;
   
   public class SummerSurfingVO extends VoBasic
   {
      
      public var id:int;
      
      public var dungeonId:int;
      
      public var praDungeonId:int;
      
      public var tip:String;
      
      public var meterMax:int;
      
      public var perMeter:int;
      
      public var perPrize:String;
      
      public var roleSpeed:int;
      
      public var upSpeed:Number;
      
      public var waveSpeed:int;
      
      public var speedUp:String;
      
      public var groupRange:String;
      
      public var propPackageNum:int;
      
      public var freeNum:int;
      
      public var challengeAgainTicket:int;
      
      public var activityId:int;
      
      public var bonus:Number;
      
      public var bonusNum:int;
      
      public var sceneChange:String;
      
      public var poss:String;
      
      public var sharkSpeed:Number;
      
      public var scaleRange:Array;
      
      public function SummerSurfingVO()
      {
         super();
      }
   }
}

