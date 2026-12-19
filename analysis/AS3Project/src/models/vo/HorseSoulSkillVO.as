package models.vo
{
   import viewers.entitys.horses.HorseEntity;
   
   public class HorseSoulSkillVO
   {
      
      private var _damgeRate:Number;
      
      private var _speedRate:Number;
      
      private var _hurtRate:Number;
      
      private var _fatigueRate:Number;
      
      private var horse:HorseEntity;
      
      public function HorseSoulSkillVO(param1:HorseEntity, param2:String)
      {
         super();
         this.horse = param1;
         var _loc3_:Array = param2.split(",");
         this._damgeRate = _loc3_[0];
         this._speedRate = _loc3_[1];
         this._hurtRate = _loc3_[2];
         this._fatigueRate = _loc3_[3];
         this.horse.setWalkRunAccelerationMax(this._speedRate);
      }
      
      public function get fatigueRate() : Number
      {
         return _fatigueRate;
      }
      
      public function set fatigueRate(param1:Number) : void
      {
         _fatigueRate = param1;
      }
      
      public function get hurtRate() : Number
      {
         return _hurtRate;
      }
      
      public function set hurtRate(param1:Number) : void
      {
         _hurtRate = param1;
      }
      
      public function get speedRate() : Number
      {
         return _speedRate;
      }
      
      public function set speedRate(param1:Number) : void
      {
         _speedRate = param1;
      }
      
      public function get damgeRate() : Number
      {
         return _damgeRate;
      }
      
      public function set damgeRate(param1:Number) : void
      {
         _damgeRate = param1;
      }
   }
}

