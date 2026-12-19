package models.vo
{
   import com.game.utils.VoBasic;
   
   public class MidAutumnVo extends VoBasic
   {
      
      public var id:int;
      
      public var propId:String;
      
      public var num:String;
      
      public var name:String;
      
      public var propIds:Array;
      
      public var nums:Array;
      
      public var tipsId:int;
      
      public function MidAutumnVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         propIds = propId.split(";");
         nums = num.split(";");
      }
   }
}

