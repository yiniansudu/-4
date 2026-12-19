package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class QuestionRewardVo extends VoBasic
   {
      
      public var id:int;
      
      public var questionIntegral:int;
      
      public var propId:String;
      
      public var num:String;
      
      public var propIds:Array;
      
      public var nums:Array;
      
      public function QuestionRewardVo()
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

