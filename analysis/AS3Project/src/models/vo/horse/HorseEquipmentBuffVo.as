package models.vo.horse
{
   import com.game.utils.VoBasic;
   
   public class HorseEquipmentBuffVo extends VoBasic
   {
      
      public var id:Number;
      
      public var equipmentId:String;
      
      public var buffId:String;
      
      public var equip2BuffId:String;
      
      public var describe:String;
      
      public function HorseEquipmentBuffVo()
      {
         super();
      }
   }
}

