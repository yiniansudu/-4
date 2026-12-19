package models.vo.pet
{
   import com.game.utils.VoBasic;
   
   public class PetPerksVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var type:int;
      
      public var buffId:int;
      
      public var attributeT1:String;
      
      public var parameterV1:Number;
      
      public var parameterV2:Number;
      
      public var parameterType:int;
      
      public var resourceId:int;
      
      public var describe:String;
      
      public var cd:int;
      
      public function PetPerksVo()
      {
         super();
      }
   }
}

