package models.vo.pet
{
   import com.game.utils.VoBasic;
   import modules.utils.Unify;
   
   public class PetEquipmentResetVo extends VoBasic
   {
      
      public var id:int;
      
      public var name:int;
      
      public var luckyReset:int;
      
      public var resetPropId:String;
      
      public var resetPropNum:String;
      
      public var equReset:String;
      
      public var equOneReset:String;
      
      public var equResetLucky:Number;
      
      public var equOneResetLucky:Number;
      
      public var propIds:Array;
      
      public var propNnums:Array;
      
      public function PetEquipmentResetVo()
      {
         super();
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
         propIds = resetPropId.split(";");
         propNnums = resetPropNum.split(";");
         propIds.unshift(id);
         propNnums.unshift(1);
      }
      
      public function get washItemAll() : Object
      {
         return Unify.getWashItem(equReset);
      }
      
      public function get washItemOne() : Object
      {
         return Unify.getWashItem(equOneReset);
      }
   }
}

