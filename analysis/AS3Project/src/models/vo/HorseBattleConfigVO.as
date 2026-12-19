package models.vo
{
   public class HorseBattleConfigVO extends HorseConfigVO
   {
      
      public var horseId:int;
      
      public var levelEffect1:int;
      
      public var levelEffect2:int;
      
      public var levelEffect3:int;
      
      public var levelEffect4:int;
      
      public var levelEffect5:int;
      
      public function HorseBattleConfigVO()
      {
         super();
      }
      
      override protected function reName() : void
      {
      }
      
      override public function getMoveType() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < type.length)
         {
            _loc1_ |= type[_loc2_];
            _loc2_++;
         }
         return _loc1_;
      }
      
      override public function buildFormXML(param1:XML) : void
      {
         super.buildFormXML(param1);
      }
   }
}

