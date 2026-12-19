package com.greensock.plugins
{
   import com.greensock.*;
   
   public class QuaternionsPlugin extends TweenPlugin
   {
      
      public static const API:Number = 1;
      
      protected static const _RAD2DEG:Number = 57.29577951308232;
      
      protected var _target:Object;
      
      protected var _quaternions:Array = [];
      
      public function QuaternionsPlugin()
      {
         super();
         this.propName = "quaternions";
         this.overwriteProps = [];
      }
      
      override public function onInitTween(param1:Object, param2:*, param3:TweenLite) : Boolean
      {
         if(param2 == null)
         {
            return false;
         }
         for(var _loc4_:String in param2)
         {
            initQuaternion(param1[_loc4_],param2[_loc4_],_loc4_);
         }
         return true;
      }
      
      public function initQuaternion(param1:Object, param2:Object, param3:String) : void
      {
         var _loc6_:Object = null;
         var _loc5_:Object = null;
         var _loc14_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc12_:Number = NaN;
         _loc6_ = param1;
         _loc5_ = param2;
         _loc14_ = Number(_loc6_.x);
         _loc11_ = Number(_loc5_.x);
         _loc8_ = Number(_loc6_.y);
         _loc9_ = Number(_loc5_.y);
         _loc7_ = Number(_loc6_.z);
         _loc10_ = Number(_loc5_.z);
         _loc13_ = Number(_loc6_.w);
         _loc15_ = Number(_loc5_.w);
         _loc12_ = _loc14_ * _loc11_ + _loc8_ * _loc9_ + _loc7_ * _loc10_ + _loc13_ * _loc15_;
         if(_loc12_ < 0)
         {
            _loc14_ *= -1;
            _loc8_ *= -1;
            _loc7_ *= -1;
            _loc13_ *= -1;
            _loc12_ *= -1;
         }
         if(_loc12_ + 1 < 0.000001)
         {
            _loc9_ = -_loc8_;
            _loc11_ = _loc14_;
            _loc15_ = -_loc13_;
            _loc10_ = _loc7_;
         }
         _loc4_ = Math.acos(_loc12_);
         _quaternions[_quaternions.length] = [_loc6_,param3,_loc14_,_loc11_,_loc8_,_loc9_,_loc7_,_loc10_,_loc13_,_loc15_,_loc12_,_loc4_,1 / Math.sin(_loc4_)];
         this.overwriteProps[this.overwriteProps.length] = param3;
      }
      
      override public function killProps(param1:Object) : void
      {
         var _loc2_:int = 0;
         _loc2_ = _quaternions.length - 1;
         while(_loc2_ > -1)
         {
            if(param1[_quaternions[_loc2_][1]] != undefined)
            {
               _quaternions.splice(_loc2_,1);
            }
            _loc2_--;
         }
         super.killProps(param1);
      }
      
      override public function set changeFactor(param1:Number) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         _loc5_ = _quaternions.length - 1;
         while(_loc5_ > -1)
         {
            _loc3_ = _quaternions[_loc5_];
            if(_loc3_[10] + 1 > 0.000001)
            {
               if(1 - _loc3_[10] >= 0.000001)
               {
                  _loc2_ = Math.sin(_loc3_[11] * (1 - param1)) * _loc3_[12];
                  _loc4_ = Math.sin(_loc3_[11] * param1) * _loc3_[12];
               }
               else
               {
                  _loc2_ = 1 - param1;
                  _loc4_ = param1;
               }
            }
            else
            {
               _loc2_ = Math.sin(3.141592653589793 * (0.5 - param1));
               _loc4_ = Math.sin(3.141592653589793 * param1);
            }
            _loc3_[0].x = _loc2_ * _loc3_[2] + _loc4_ * _loc3_[3];
            _loc3_[0].y = _loc2_ * _loc3_[4] + _loc4_ * _loc3_[5];
            _loc3_[0].z = _loc2_ * _loc3_[6] + _loc4_ * _loc3_[7];
            _loc3_[0].w = _loc2_ * _loc3_[8] + _loc4_ * _loc3_[9];
            _loc5_--;
         }
      }
   }
}

