package com.wdcgame.astart.functionUtl
{
   public class ExecFunctions
   {
      
      private var $execFuncs:Vector.<Function>;
      
      private var $execArgs:Vector.<Array>;
      
      private var _numFunc:uint;
      
      private var isHasDelFunc:Boolean;
      
      private var _destroyed:Boolean;
      
      public function ExecFunctions()
      {
         super();
         $execFuncs = new Vector.<Function>();
         $execArgs = new Vector.<Array>();
      }
      
      public function addFunc(param1:Function, param2:Array = null) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         if(param1 != null)
         {
            _loc3_ = $execFuncs.indexOf(param1);
            if(_loc3_ == -1)
            {
               _loc4_ = int($execFuncs.length);
               $execFuncs[_loc4_] = param1;
               $execArgs[_loc4_] = param2;
               _numFunc = _numFunc + 1;
               return true;
            }
         }
         return false;
      }
      
      public function removeFunc(param1:Function) : void
      {
         var _loc2_:int = $execFuncs.indexOf(param1);
         if(_loc2_ != -1)
         {
            $execFuncs[_loc2_] = null;
            $execArgs[_loc2_] = null;
            _numFunc = _numFunc - 1;
            isHasDelFunc = true;
         }
      }
      
      private function delFuncByDelLabel() : void
      {
         var _loc1_:int = 0;
         if(isHasDelFunc)
         {
            _loc1_ = $execFuncs.length - 1;
            while(_loc1_ > -1)
            {
               if(!$execFuncs[_loc1_])
               {
                  $execFuncs.splice(_loc1_,1);
                  $execArgs.splice(_loc1_,1);
               }
               _loc1_--;
            }
            isHasDelFunc = false;
         }
      }
      
      public function exec() : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc1_:Function = null;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < $execFuncs.length)
         {
            _loc1_ = $execFuncs[_loc3_];
            if(_loc1_ != null)
            {
               if(_loc1_.apply(null,$execArgs[_loc3_]))
               {
                  _loc2_ = true;
               }
            }
            _loc3_++;
         }
         delFuncByDelLabel();
         return _loc2_;
      }
      
      public function exec_additionalArgs(param1:Array) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:Function = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < $execFuncs.length)
         {
            _loc2_ = $execFuncs[_loc4_];
            if(_loc2_ != null)
            {
               if(_loc2_.apply(null,param1 ? ($execArgs[_loc4_] ? param1.concat($execArgs[_loc4_]) : param1) : null))
               {
                  _loc3_ = true;
               }
            }
            _loc4_++;
         }
         delFuncByDelLabel();
         return _loc3_;
      }
      
      public function exec_appointedArgs(param1:Array) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:Function = null;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < $execFuncs.length)
         {
            _loc2_ = $execFuncs[_loc4_];
            if(_loc2_ != null)
            {
               if(_loc2_.apply(null,param1))
               {
                  _loc3_ = true;
               }
            }
            _loc4_++;
         }
         delFuncByDelLabel();
         return _loc3_;
      }
      
      public function reset() : void
      {
         $execFuncs = new Vector.<Function>();
         $execArgs = new Vector.<Array>();
         _numFunc = 0;
      }
      
      public function destroy() : void
      {
         $execFuncs = null;
         $execArgs = null;
         _destroyed = true;
      }
      
      public function get numFunc() : uint
      {
         return _numFunc;
      }
      
      public function get destroyed() : Boolean
      {
         return _destroyed;
      }
   }
}

