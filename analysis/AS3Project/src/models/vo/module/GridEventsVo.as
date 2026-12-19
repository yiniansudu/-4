package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class GridEventsVo extends VoBasic
   {
      
      public var id:int;
      
      public var type:int;
      
      public var item:String;
      
      public var num:String;
      
      public var itemProbability:String;
      
      public var describe:String;
      
      public var items:Array;
      
      public var nums:Array;
      
      public var itemProbabilitys:Array;
      
      public function GridEventsVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         items = item.split(";");
         nums = item.split(";");
         itemProbabilitys = item.split(";");
      }
   }
}

