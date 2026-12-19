package models.vo
{
   import com.game.utils.VoBasic;
   
   public class DungeonThemeVo extends VoBasic
   {
      
      public var id:int;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var dungeon:String;
      
      public var dungeonAll:String;
      
      public var dungeonLevel:String;
      
      public var icon:String;
      
      public var rewardId:String;
      
      public var isLock:String;
      
      public function DungeonThemeVo()
      {
         super();
      }
   }
}

