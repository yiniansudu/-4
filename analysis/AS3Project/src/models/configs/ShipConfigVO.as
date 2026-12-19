package models.configs
{
   import models.vo.RoleConfigVO;
   
   public class ShipConfigVO extends RoleConfigVO
   {
      
      public var dropMoney:Number;
      
      public var dropID:int;
      
      public var walkSpeed:Number;
      
      public var attackRate:int;
      
      public function ShipConfigVO()
      {
         super();
      }
      
      override protected function reName() : void
      {
      }
   }
}

