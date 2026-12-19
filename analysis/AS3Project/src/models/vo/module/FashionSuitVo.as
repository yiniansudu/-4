package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class FashionSuitVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var relateFashionID:String;
      
      public var attributeT1:String;
      
      public var attributV1:Number;
      
      public var attributeT2:String;
      
      public var attributV2:Number;
      
      public var attributeT3:String;
      
      public var attributV3:Number;
      
      public var XPIndex:Number;
      
      public var fashionQuaIndex:Number;
      
      public var skillId:int;
      
      public var describe:String;
      
      public var dungeonAttribute:String;
      
      public var fashionHasTime:Boolean;
      
      public function FashionSuitVo()
      {
         super();
      }
   }
}

