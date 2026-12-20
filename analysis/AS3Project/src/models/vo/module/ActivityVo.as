package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ActivityVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var name:String;
      
      public var icon:String;
      
      public var picture:String;
      
      public var url:String;
      
      public var propId:int;
      
      public var receiveNum:int;
      
      public var creatArchiveTime:String;
      
      public var shelfTime:String;
      
      public var underTime:String;
      
      public var order:int;
      
      public var dungeonId:int;
      
      public var challengeAgainPointTicket:int;
      
      public var itemId:String;
      
      public var itemIds:Array;
      
      public var helpIcon:String;
      
      public var targetDungeonId:String;
      
      public var dungeonIcon:String;
      
      public var childId:String;
      
      public var targetDungeonIds:Array;
      
      public var dungeonIcons:Array;
      
      public var childIds:Array;
      
      public var timePos:int;
      
      public var rewardId:int;

      public var buffSceneId:String = "-1";
      
      public var ticket:int;
      
      public var roleType:String;
      
      public function ActivityVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         targetDungeonIds = targetDungeonId.split(";");
         dungeonIcons = dungeonIcon.split(";");
         childIds = childId.split(";");
         itemIds = itemId.split(";");
      }
   }
}

