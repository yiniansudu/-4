package models.vo.pet
{
   import com.game.utils.VoBasic;
   
   public class PetEquipmentEvolveVo extends VoBasic
   {
      
      public var id:String;
      
      public var oldId:int;
      
      public var name:int;
      
      public var refineLevel:int;
      
      public var evolvePointTicket:int;
      
      public var evolvePropId:String;
      
      public var evolvePropNum:String;
      
      public var randomDoubleAtt:int;
      
      public var newEquipmentId:int;
      
      public var propIds:Array;
      
      public var propNnums:Array;
      
      public function PetEquipmentEvolveVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         propIds = evolvePropId.split(";");
         propNnums = evolvePropNum.split(";");
         propIds.unshift(newEquipmentId);
         propIds.unshift(id);
         propNnums.unshift(1);
         propNnums.unshift(1);
      }
   }
}

