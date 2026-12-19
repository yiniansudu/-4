package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TimeRepeatVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var level:int;
      
      public var iconId:String;
      
      public var dungeonId:String;
      
      public var describe:String;
      
      public function TimeRepeatVo()
      {
         super();
      }
   }
}

