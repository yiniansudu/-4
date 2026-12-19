package models.vo.module
{
   import com.game.utils.VoBasic;
   
   public class SkillLevVo extends VoBasic
   {
      
      public var id:int;
      
      public var level:int;
      
      public var roleLev:String;
      
      public var consumeSpirit:String;
      
      public var propId:String;
      
      public var propNum:String;
      
      public var attributeV:String;
      
      public var currentLevel:int = 1;
      
      public function SkillLevVo()
      {
         super();
      }
      
      public function getRoleLev(param1:int = -1) : int
      {
         return getValue(roleLev,param1);
      }
      
      public function getConsumeSpirit(param1:int = -1) : int
      {
         return getValue(consumeSpirit,param1);
      }
      
      public function getPropId(param1:int = -1) : int
      {
         return getValue(propId,param1);
      }
      
      public function getPropNum(param1:int = -1) : int
      {
         return getValue(propNum,param1);
      }
      
      public function getAttributeV(param1:int = -1) : int
      {
         return getValue(attributeV,param1);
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
         return _loc3_[param2 - 1];
      }
      
      public function get maxLevel() : int
      {
         return roleLev.split(";").length;
      }
   }
}

