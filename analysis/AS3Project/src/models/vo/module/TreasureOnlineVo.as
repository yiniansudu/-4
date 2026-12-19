package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class TreasureOnlineVo extends VoBasic
   {
      
      public var id:int;
      
      public var day:int;
      
      public var order:String;
      
      public var orders:Array;
      
      public var num:String;
      
      public var probability:String;
      
      public var propId:int;
      
      public var cd:String;
      
      public var cds:Array;
      
      public function TreasureOnlineVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         cds = cd.split(";");
         orders = order.split(";");
      }
   }
}

