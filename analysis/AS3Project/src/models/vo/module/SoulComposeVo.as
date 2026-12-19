package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SoulComposeVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var itemId:String;
      
      public var num:String;
      
      public var consumeSpirit:Number;
      
      public var probability:Number;
      
      public var label:Number;
      
      public var conditions:Number;
      
      public var roleConditions:Number;
      
      public var order:int = 0;
      
      public var type:int = 0;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function SoulComposeVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = itemId.split(";");
         nums = num.split(";");
      }
   }
}

