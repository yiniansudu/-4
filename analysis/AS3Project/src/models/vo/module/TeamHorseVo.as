package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TeamHorseVo extends VoBasic
   {
      
      public var id:Number;
      
      public var subDungeonId:String;
      
      public var subDungeonIcon:String;
      
      public var dungeonColour:String;
      
      public var showItemId:String;
      
      public var powerMin:Number;
      
      public var showPropId:String;
      
      public var showPropNum:String;
      
      public function TeamHorseVo()
      {
         super();
      }
   }
}

