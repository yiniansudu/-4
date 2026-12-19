package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class BodyLevVo extends VoBasic
   {
      
      public var id:Number;
      
      public var levelMax:Number;
      
      public var propId:Number;
      
      public var propNum:Number;
      
      public var attributeT:String;
      
      public var attributV:String;
      
      public var exp:Number;
      
      public var addexp:Number;
      
      public var expPos:Number;
      
      public var addexpProbability:Number;
      
      public var PointTicket:Number;
      
      public var PointProbability:Number;
      
      public var describe:String = "bodyLev没有配置：describe";
      
      public function BodyLevVo()
      {
         super();
      }
   }
}

