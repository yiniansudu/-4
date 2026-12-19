package models.vo
{
   import models.vo.horse.HorseInfoVo;
   
   public class HorseVO extends UserVO
   {
      
      public var fatigueMax:int;
      
      public var ridingFatigue:int;
      
      public var ridingFatigue2:int;
      
      public var reFatigue:int;
      
      public var fatigue:int;
      
      public var enterState:int = -1;
      
      public var canUse:Boolean;
      
      public var hosrseInfo:HorseInfoVo;
      
      public var canNotAddExp:Boolean;
      
      private var _horseSoulProperty:HorseSoulSkillVO;
      
      public var nextHorse:HorseVO;
      
      public function HorseVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         super.buildFromObject(param1);
         this.fatigue = 0;
         canUse = true;
      }
      
      public function updateFatigue() : void
      {
         if(this.enterState == 1)
         {
            var RidingFatigueTune:int = int(LocalServerMethod.gameConfig.RidingFatigueTune.number);
            if(RidingFatigueTune == 0)
            {
               this.fatigue += ridingFatigue * this.getFatigueRate();
            }
            this.fatigue += ridingFatigue2;
            if(this.fatigue >= fatigueMax)
            {
               this.fatigue = fatigueMax;
               this.canUse = false;
            }
         }
         else if(this.enterState == 0)
         {
            this.fatigue -= reFatigue;
            if(this.fatigue <= 0)
            {
               this.fatigue = 0;
               this.canUse = true;
            }
         }
      }
      
      private function getFatigueRate() : int
      {
         if(this._horseSoulProperty)
         {
            return this._horseSoulProperty.fatigueRate;
         }
         return 1;
      }
      
      override public function addReFatigue(param1:Number) : void
      {
         this.fatigue += param1;
      }
      
      override public function getHorseSoulProperty() : HorseSoulSkillVO
      {
         return this._horseSoulProperty;
      }
      
      public function setHorseSoulSkillVO(param1:HorseSoulSkillVO) : void
      {
         this._horseSoulProperty = param1;
      }
   }
}

