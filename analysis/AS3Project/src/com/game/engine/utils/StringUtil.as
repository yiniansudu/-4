package com.game.engine.utils
{
   import flash.geom.Matrix;
   
   public class StringUtil
   {
      
      public function StringUtil()
      {
         super();
      }
      
      public static function replaceWords(param1:String = "", ... rest) : String
      {
         var _loc5_:* = undefined;
         var _loc3_:String = "{}";
         var _loc4_:RegExp = new RegExp(_loc3_);
         var _loc6_:int = 0;
         while(_loc4_.test(param1))
         {
            _loc5_ = _loc4_.exec(param1);
            param1 = param1.replace(_loc4_,rest[_loc6_]);
            _loc6_++;
         }
         return param1;
      }
      
      public static function isWhitespace(param1:String) : Boolean
      {
         return trim(param1).length == 0;
      }
      
      public static function trim(param1:String) : String
      {
         return rtrim(ltrim(param1));
      }
      
      public static function ltrim(param1:String) : String
      {
         var _loc2_:RegExp = /^\s*/;
         return param1.replace(_loc2_,"");
      }
      
      public static function rtrim(param1:String) : String
      {
         var _loc2_:RegExp = /\s*$/;
         return param1.replace(_loc2_,"");
      }
      
      public static function stringToMatrix(param1:String) : Array
      {
         var _loc3_:RegExp = /[(]([a-z0-9.=,-\s]*)[)]/g;
         var _loc4_:Object = _loc3_.exec(param1);
         var _loc2_:Array = [];
         _loc2_.push(buildMatrixString(_loc4_[1]));
         while(_loc4_)
         {
            _loc4_ = _loc3_.exec(param1);
            if(_loc4_)
            {
               _loc2_.push(buildMatrixString(_loc4_[1]));
            }
         }
         return _loc2_;
      }
      
      private static function buildMatrixString(param1:String) : Matrix
      {
         var _loc7_:int = 0;
         var _loc4_:String = null;
         var _loc2_:Array = null;
         var _loc3_:String = null;
         var _loc5_:Array = param1.split(",");
         var _loc6_:Matrix = new Matrix();
         _loc7_ = 0;
         while(_loc7_ < _loc5_.length)
         {
            _loc4_ = _loc5_[_loc7_];
            _loc2_ = _loc4_.split("=");
            _loc3_ = _loc2_[0];
            _loc3_ = trim(_loc3_);
            _loc6_[_loc3_] = _loc2_[1];
            _loc7_++;
         }
         return _loc6_;
      }
      
      public static function getSepArray(param1:String) : Array
      {
         if(param1.indexOf(";") != -1)
         {
            return param1.split(";");
         }
         if(param1.indexOf(",") != -1)
         {
            return param1.split(",");
         }
         return [param1];
      }
   }
}

