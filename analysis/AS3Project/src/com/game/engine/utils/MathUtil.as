package com.game.engine.utils
{
   import models.managers.BattleModelManager;
   
   public class MathUtil
   {
      
      public function MathUtil()
      {
         super();
      }
      
      public static function decimal(param1:Number, param2:int, param3:Boolean = false) : Number
      {
         var _loc5_:int = Math.pow(10,param2);
         var _loc4_:Number = Math.floor(param1 * _loc5_) / _loc5_;
         if(param3)
         {
            _loc4_ = Math.ceil(param1 * _loc5_) / _loc5_;
         }
         return _loc4_;
      }
      
      public static function random(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = NaN;
         return param1 + BattleModelManager.getIns().getRandom() * (param2 - param1);
      }
      
      public static function randNum(param1:Number, param2:Number) : Array
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:* = undefined;
         var _loc5_:Number = NaN;
         var _loc3_:int = param2 - param1 + 1;
         var _loc4_:Array = [];
         _loc8_ = 0;
         while(_loc8_ < _loc3_)
         {
            _loc4_[_loc8_] = param2 - _loc8_;
            _loc8_++;
         }
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_ = _loc4_[_loc7_];
            _loc5_ = int(BattleModelManager.getIns().getRandom() * _loc3_);
            _loc4_[_loc7_] = _loc4_[_loc5_];
            _loc4_[_loc5_] = _loc6_;
            _loc7_++;
         }
         return _loc4_;
      }
      
      public static function randArr(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc4_:* = undefined;
         var _loc3_:Number = NaN;
         var _loc2_:int = int(param1.length);
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc4_ = param1[_loc5_];
            _loc3_ = int(BattleModelManager.getIns().getRandom() * _loc2_);
            param1[_loc5_] = param1[_loc3_];
            param1[_loc3_] = _loc4_;
            _loc5_++;
         }
      }
      
      public static function rand1_1() : int
      {
         if(BattleModelManager.getIns().getRandom() < 0.5)
         {
            return -1;
         }
         return 1;
      }
   }
}

