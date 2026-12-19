package com.game.utils
{
   public class StringUtils
   {
      
      public static var filterDict:Object;
      
      public function StringUtils()
      {
         super();
      }
      
      public static function trim(param1:String) : String
      {
         if(param1 == null)
         {
            return null;
         }
         return param1.replace(/^\s+|\s+$/sg,"");
      }
      
      public static function toUpperCaseFirst(param1:String) : String
      {
         var _loc3_:String = param1.slice(0,1);
         var _loc2_:String = param1.slice(1);
         _loc3_ = _loc3_.toUpperCase();
         return _loc3_ + _loc2_;
      }
      
      public static function toLowerCaseFirst(param1:String) : String
      {
         var _loc3_:String = param1.slice(0,1);
         var _loc2_:String = param1.slice(1);
         _loc3_ = _loc3_.toLowerCase();
         return _loc3_ + _loc2_;
      }
      
      public static function initChatfilter(param1:String) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Object = null;
         var _loc7_:uint = 0;
         var _loc4_:String = null;
         if(!filterDict)
         {
            filterDict = {};
            var _loc6_:Array = param1.split(",");
            for each(var _loc2_:String in _loc6_)
            {
               if(_loc2_ != "")
               {
                  _loc5_ = _loc2_.length;
                  _loc3_ = filterDict;
                  _loc7_ = 0;
                  while(_loc7_ < _loc5_)
                  {
                     _loc4_ = _loc2_.charAt(_loc7_);
                     if(!_loc3_[_loc4_])
                     {
                        _loc3_[_loc4_] = {};
                     }
                     if(_loc7_ == _loc5_ - 1)
                     {
                        _loc3_[_loc4_].isLast = true;
                     }
                     _loc3_ = _loc3_[_loc4_];
                     _loc7_++;
                  }
               }
            }
            return;
         }
      }
      
      public static function filterChatContent2(param1:String, param2:String) : String
      {
         var _loc4_:Array = param1.split(",");
         for each(var _loc3_:String in _loc4_)
         {
            if(_loc3_ != "")
            {
               while(param2.indexOf(_loc3_) != -1)
               {
                  param2 = param2.replace(_loc3_,"*");
               }
            }
         }
         return param2;
      }
      
      public static function filterChatContent(param1:String) : String
      {
         var _loc6_:uint = 0;
         var _loc3_:Object = null;
         var _loc8_:String = null;
         var _loc9_:uint = 0;
         var _loc2_:String = null;
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = param1;
         while(param1.length > 0)
         {
            _loc6_ = uint(param1.length);
            _loc3_ = filterDict;
            _loc8_ = "";
            _loc9_ = 0;
            while(_loc9_ < _loc6_)
            {
               _loc2_ = param1.charAt(_loc9_);
               _loc8_ += _loc2_;
               if(!_loc3_[_loc2_])
               {
                  break;
               }
               if(_loc3_[_loc2_].isLast == true)
               {
                  _loc7_ = _loc8_.length;
                  _loc5_ = "";
                  while(_loc7_ > 0)
                  {
                     _loc5_ += "*";
                     _loc7_--;
                  }
                  _loc4_ = _loc4_.replace(_loc8_,_loc5_);
                  param1 = param1.replace(_loc8_,_loc5_);
                  break;
               }
               _loc3_ = _loc3_[_loc2_];
               _loc9_++;
            }
            if(param1.length <= 1)
            {
               break;
            }
            param1 = param1.substr(1,param1.length - 1);
         }
         return _loc4_;
      }
      
      public static function containsFilter(param1:String) : Boolean
      {
         var _loc4_:uint = 0;
         var _loc3_:Object = null;
         var _loc5_:uint = 0;
         var _loc2_:String = null;
         while(param1.length > 0)
         {
            _loc4_ = uint(param1.length);
            _loc3_ = filterDict;
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc2_ = param1.charAt(_loc5_);
               if(_loc3_[_loc2_])
               {
                  if(_loc3_[_loc2_].isLast == true)
                  {
                     return true;
                  }
                  _loc3_ = _loc3_[_loc2_];
               }
               _loc5_++;
            }
            if(param1.length <= 1)
            {
               break;
            }
            param1 = param1.substr(1,param1.length - 1);
         }
         return false;
      }
   }
}

