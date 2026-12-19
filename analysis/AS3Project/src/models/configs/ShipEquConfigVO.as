package models.configs
{
   import com.game.utils.VoBasic;
   
   public class ShipEquConfigVO extends VoBasic
   {
      
      public var id:int;
      
      public var name:String;
      
      public var itemType:int;
      
      public var quality:int;
      
      public var part:String;
      
      public var batteryType:int;
      
      public var attackRate:Number;
      
      public var atk:Number;
      
      public var bulletSpeed:Number;
      
      public var bulletTime:Number;
      
      public var bulletThrough:int = 1;
      
      public var walkSpeed:Number;
      
      public var hpMax:Number;
      
      public var resourcesId:Number;
      
      public function ShipEquConfigVO()
      {
         super();
      }
   }
}

