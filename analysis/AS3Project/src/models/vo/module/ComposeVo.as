package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class ComposeVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:String;
      
      public var num:String;
      
      public var consumeSpirit:String;
      
      public var probability:Number;
      
      public var label:int;
      
      public var conditions:int;
      
      public var roleConditions:int;
      
      public var probabilityItem:int;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function ComposeVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = itemId.split(";");
         nums = num.split(";");
         if(label >= 10)
         {
            label *= 0.1;
         }
      }
   }
}

