package models.vo
{
   import com.game.utils.VoBasic;
   
   public class ToolTopIconVo extends VoBasic
   {
      
      public var id:uint;
      
      public var activityId:Number;
      
      public var name:String;
      
      public var content:String;
      
      public var container:int;
      
      public var together:String;
      
      public var isClose:int = 0;
      
      public var dungeonId:String;
      
      public var roleLevel:Number;
      
      public var openDungeonId:Number;
      
      public var order:Number;
      
      public function ToolTopIconVo()
      {
         super();
      }
   }
}

