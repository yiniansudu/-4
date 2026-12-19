package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class EquipmentEvolveVo extends VoBasic
   {
      
      public var id:Number;
      
      public var order:Number;
      
      public var name:String;
      
      public var evolvePropId:String;
      
      public var evolvePropNum:String;
      
      public var evolveEquipmentId:Number;
      
      public var newEquipmentId:Number;
      
      public function EquipmentEvolveVo()
      {
         super();
      }
   }
}

