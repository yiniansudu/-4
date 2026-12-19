package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class HorseSoulVo extends VoBasic
   {
      
      public var id:Number;
      
      public var name:String;
      
      public var levelMax:Number;
      
      public var pos:Number;
      
      public var propId:Number;
      
      public var propNum:Number;
      
      public var attributeT:String;
      
      public var attributV:String;
      
      public var expT:String;
      
      public var exp:Number;
      
      public var addexp:Number;
      
      public var addexpProbability:Number;
      
      public var skillId:String;
      
      public var attributV_1:String;
      
      public var skillLevel:String = "2;5";
      
      public function HorseSoulVo()
      {
         super();
      }
   }
}

