package models.vo
{
   public class NpcConfigVO extends RoleConfigVO
   {
      
      public var type:int;
      
      public var visibleAfterTaskId:int;
      
      public var hideAfterTaskId:int;
      
      public var shopId:int;
      
      public var visibleAfterDungeonId:int;
      
      public var visibleAfterLevel:int;
      
      public var talk:String = "";
      
      public var dungeonIds:Array = [];
      
      public var dungeonId:String;
      
      public var iconId:String;
      
      public var describe:String;
      
      public var describe2:String = "空内容";
      
      public var itemIds:Array = [];
      
      public var itemId:String;
      
      public var labelName:String;
      
      public var taskId:Number = 1;
      
      public var isShowBtn:Number = 1;
      
      public var btn2RoleLevel:Number = 1;
      
      public var btn2dungeonId:String = "1";
      
      public var btn3RoleLevel:Number = 1;
      
      public var btn3dungeonId:String = "1";
      
      public var btn4RoleLevel:Number = 1;
      
      public var btn4dungeonId:String = "1";
      
      public function NpcConfigVO()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         if(dungeonId != "-1")
         {
            dungeonIds = dungeonId.split(";");
         }
         if(itemId != "-1")
         {
            itemIds = itemId.split(";");
         }
      }
      
      override protected function reName() : void
      {
      }
      
      override public function getType() : String
      {
         return "role";
      }
      
      override public function getMoveType() : int
      {
         return 1;
      }
   }
}

