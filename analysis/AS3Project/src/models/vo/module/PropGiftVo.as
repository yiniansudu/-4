package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class PropGiftVo extends VoBasic
   {
      
      public var id:int;
      
      public var sendPropId:String;
      
      public var getPropId:String;
      
      public var getNum:String;
      
      public var targetType:int;
      
      public var targetId:int;
      
      public var sendPropIds:Array;
      
      public var getPropIds:Array;
      
      public var getNums:Array;
      
      public function PropGiftVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         sendPropIds = sendPropId.split(";");
         getPropIds = getPropId.split(";");
         getNums = getNum.split(";");
      }
   }
}

