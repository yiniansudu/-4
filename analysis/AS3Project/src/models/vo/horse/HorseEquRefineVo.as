package models.vo.horse
{
   import com.game.utils.VoBasic;
   
   public class HorseEquRefineVo extends VoBasic
   {
      
      public var id:int;
      
      public var level:String;
      
      public var itemId:String;
      
      public var num:String;
      
      public var levels:Array;
      
      public var itemIds:Array;
      
      public var nums:Array;
      
      public function HorseEquRefineVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         levels = level.split(";");
         itemIds = itemId.split(";");
         nums = num.split(";");
      }
   }
}

