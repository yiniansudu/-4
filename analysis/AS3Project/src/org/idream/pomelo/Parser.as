package org.idream.pomelo
{
   public class Parser
   {
      
      public function Parser()
      {
         super();
      }
      
      public static function parse(param1:Object) : Object
      {
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc4_:Object = {};
         var _loc2_:Object = {};
         var _loc3_:Object = {};
         for(var _loc8_:String in param1)
         {
            _loc5_ = _loc8_.split(" ");
            if(_loc5_[0] == "message")
            {
               _loc3_[_loc5_[1]] = param1[_loc8_];
            }
         }
         for(var _loc7_:String in param1)
         {
            _loc6_ = _loc7_.split(" ");
            if(_loc6_.length == 1)
            {
               _loc4_[_loc7_] = parseObject(_loc3_,param1[_loc7_],_loc2_);
            }
            else
            {
               _loc4_[_loc6_[1]] = parseObject(_loc3_,param1[_loc7_],_loc2_);
               _loc2_[_loc6_[1]] = _loc4_[_loc6_[1]];
            }
         }
         return _loc4_;
      }
      
      public static function parseObject(param1:Object, param2:Object, param3:Object) : Object
      {
         var _loc7_:* = undefined;
         var _loc8_:Array = null;
         var _loc11_:Boolean = false;
         var _loc9_:Object = {};
         var _loc4_:Object = {};
         var _loc6_:Object = {};
         for(var _loc13_:String in param3)
         {
            _loc6_[_loc13_] = param3[_loc13_];
         }
         for(var _loc10_:String in param2)
         {
            _loc7_ = param2[_loc10_];
            switch((_loc8_ = _loc10_.split(" "))[0])
            {
               case "message":
                  if(_loc8_.length === 2)
                  {
                     _loc6_[_loc8_[1]] = parseObject(param1,_loc7_,_loc6_);
                  }
                  break;
               case "required":
               case "optional":
               case "repeated":
                  if(_loc8_.length !== 3)
                  {
                     throw new Error("params length not 3:" + _loc10_);
                  }
                  if(_loc4_[_loc7_])
                  {
                     throw new Error("tag " + _loc7_ + " has exist:" + _loc10_);
                  }
                  if(!_loc6_[_loc8_[1]])
                  {
                     switch(_loc8_[1])
                     {
                        case "uInt32":
                        case "int32":
                        case "sInt32":
                        case "float":
                        case "double":
                        case "string":
                           break;
                        default:
                           if(param1[_loc8_[1]])
                           {
                              _loc6_[_loc8_[1]] = param3[_loc8_[1]] = parseObject(param1,param1[_loc8_[1]],{});
                              break;
                           }
                           throw new Error("base type must be uInt32,int32,sInt32,float,double,string:" + _loc10_);
                     }
                  }
                  _loc9_[_loc8_[2]] = {
                     "option":_loc8_[0],
                     "type":_loc8_[1],
                     "tag":_loc7_
                  };
                  _loc4_[_loc7_] = _loc8_[2];
            }
         }
         _loc9_.__messages = _loc6_;
         _loc9_.__tags = _loc4_;
         for(var _loc5_:String in _loc6_)
         {
            _loc11_ = false;
            for(var _loc12_:String in _loc9_)
            {
               if(_loc9_[_loc12_].type === _loc5_)
               {
                  _loc11_ = true;
                  break;
               }
            }
            if(!_loc11_)
            {
               delete _loc6_[_loc5_];
            }
         }
         return _loc9_;
      }
   }
}

