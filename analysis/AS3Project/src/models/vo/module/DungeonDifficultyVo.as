package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class DungeonDifficultyVo extends VoBasic
   {
      
      public var id:int;
      
      public var difficult:String;
      
      public var roleLevel:String;
      
      public function DungeonDifficultyVo()
      {
         super();
      }
   }
}

