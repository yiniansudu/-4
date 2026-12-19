package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class GridVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var eventsId:int;
      
      public var icon:String;
      
      public var isEnd:int;
      
      public var isJump:int;
      
      public function GridVo()
      {
         super();
      }
   }
}

