package models.vo.horse
{
   import models.vo.module.HorseSoulVo;
   import models.vo.pet.PetItemVo;
   import modules.utils.Unify;
   
   public class HorseItemVo extends PetItemVo
   {
      
      public var horseSoul:Object = {};
      
      public var horseAtkPoint:Number = 0;
      
      public function HorseItemVo()
      {
         super();
      }
      
      public function getWSSkill() : Object
      {
         var _loc2_:Object = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc14_:Array = Unify.vos("HorseSoul.xml");
         var _loc10_:int = int(_loc14_.length);
         var _loc8_:HorseSoulVo = _loc14_[0];
         var _loc13_:Array = _loc8_.skillLevel.split(";");
         var _loc1_:Array = _loc8_.skillId.split(";");
         var _loc5_:Array = _loc8_.attributV_1.split(";");
         var _loc6_:int = int(_loc13_.length);
         var _loc12_:Array = [0,0,0,0,0];
         for(var _loc9_:String in horseSoul)
         {
            _loc2_ = horseSoul[_loc9_];
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc4_ = int(_loc13_[_loc7_]);
               if(_loc2_.level >= _loc4_)
               {
                  var _loc15_:int = _loc7_;
                  var _loc16_:Number = _loc12_[_loc15_] + _loc4_;
                  _loc12_[_loc15_] = _loc16_;
               }
               _loc7_++;
            }
         }
         _loc7_ = _loc6_ - 1;
         while(_loc7_ >= 0)
         {
            _loc4_ = int(_loc13_[_loc7_]);
            _loc11_ = _loc4_ * _loc10_;
            _loc3_ = int(_loc12_[_loc7_]);
            if(_loc3_ >= _loc11_)
            {
               return {
                  "vo":_loc8_,
                  "skillId":_loc1_[_loc7_],
                  "lvAll":_loc11_,
                  "attributV_1":_loc5_[_loc7_]
               };
            }
            _loc7_--;
         }
         return null;
      }
   }
}

