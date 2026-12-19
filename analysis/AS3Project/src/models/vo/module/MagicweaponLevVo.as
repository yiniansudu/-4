package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class MagicweaponLevVo extends VoBasic
   {
      
      public var id:int;
      
      public var level:int;
      
      public var consumeSpirit:String;
      
      public var propId:String;
      
      public var propNum:String;
      
      public var currentLevel:int = 1;
      
      public var evolvePropId:int;
      
      public var evolvePropNum:int;
      
      public var prevMagicweaponId:String;
      
      public var PointTicket:String;
      
      public function MagicweaponLevVo()
      {
         super();
      }
      
      public function getConsumeSprite(param1:int = -1) : int
      {
         return getValue(consumeSpirit,param1);
      }
      
      public function getTikcet(param1:int = -1) : int
      {
         return getValue(PointTicket,param1);
      }
      
      public function getPropId(param1:int) : int
      {
         return getValue(propId,param1);
      }
      
      public function getPropNum(param1:int = -1) : int
      {
         return getValue(propNum,param1);
      }
      
      private function getValue(param1:String, param2:int) : int
      {
         var _loc3_:Array = param1.split(";");
         if(param2 < 0)
         {
            param2 = currentLevel;
         }
         if(param2 >= _loc3_.length)
         {
            param2 = int(_loc3_.length);
         }
         return _loc3_[param2];
      }
   }
}

