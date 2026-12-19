package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class MakeVo extends VoBasic
   {
      
      public var id:int;
      
      public var itemId:String;
      
      public var num:String;
      
      public var consumeSpirit:int;
      
      public var targetId:int;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function MakeVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         itemIds = itemId.split(",");
         nums = num.split(",");
      }
   }
}

