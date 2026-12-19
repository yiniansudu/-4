package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class BodyTrainVo extends VoBasic
   {
      
      public var id:Number;
      
      public var bodyValue:String;
      
      public function BodyTrainVo()
      {
         super();
      }
      
      public function getValue(param1:int) : Number
      {
         var _loc2_:Array = bodyValue.split(";");
         return _loc2_[param1];
      }
   }
}

