package com.game.ui
{
   import models.managers.BattleModelManager;
   
   public class KeyControl
   {
      
      public static const UP:String = "up";
      
      public static const RIGHT_UP:String = "upRight";
      
      public static const RIGHT:String = "D";
      
      public static const RIGHT_DOWN:String = "RIGHT_DOWN";
      
      public static const DOWN:String = "DOWN";
      
      public static const LEFT_DOWN:String = "LEFT_DOWN";
      
      public static const LEFT:String = "A";
      
      public static const LEFT_UP:String = "LEFT_UP";
      
      private var _keyboard:KeyboradInput;
      
      private var _pressedKey:Array;
      
      private var _lastPressTime:Number = -1;
      
      private var _double:Boolean;
      
      private var _hasPressedKeys:Array;
      
      private var _lastPressKey:uint;
      
      private var deleted:Boolean;
      
      public function KeyControl()
      {
         super();
      }
      
      public function set double(param1:Boolean) : void
      {
         _double = param1;
      }
      
      public function initialization(param1:KeyboradInput) : void
      {
         _keyboard = param1;
         _pressedKey = [];
         _hasPressedKeys = new Array(256);
      }
      
      public function update() : void
      {
      }
      
      public function add(param1:uint) : void
      {
         if(!_hasPressedKeys[param1])
         {
            _hasPressedKeys[param1] = new KeyVO(String(param1),BattleModelManager.getIns().getGameTimer(),-1);
         }
         else
         {
            KeyVO(_hasPressedKeys[param1]).current = BattleModelManager.getIns().getGameTimer();
         }
         var _loc3_:String = String.fromCharCode(param1);
         var _loc2_:int = _pressedKey.indexOf(param1);
         if(_loc2_ == -1)
         {
            _pressedKey.unshift(param1);
         }
         if(BattleModelManager.getIns().getGameTimer() - _lastPressTime < 500 && _lastPressKey == param1 && !_double && (param1 == _keyboard.getKeyCode("D") || param1 == _keyboard.getKeyCode("A") || param1 == _keyboard.getKeyCode("LEFT") || param1 == _keyboard.getKeyCode("RIGHT") || param1 == _keyboard.getKeyCode("UP") || param1 == _keyboard.getKeyCode("DOWN")))
         {
            if(KeyVO(_hasPressedKeys[param1]).last == -1)
            {
               return;
            }
            if(KeyVO(_hasPressedKeys[param1]).current - KeyVO(_hasPressedKeys[param1]).last <= 500)
            {
               _double = true;
            }
         }
         _lastPressTime = getLastTimer();
         _lastPressKey = param1;
      }
      
      private function getLastTimer() : Number
      {
         return BattleModelManager.getIns().getGameTimer();
      }
      
      public function remove(param1:uint) : void
      {
         var _loc2_:int = _pressedKey.indexOf(param1);
         if(_loc2_ != -1)
         {
            _pressedKey.splice(_loc2_,1);
         }
         if(_hasPressedKeys[param1])
         {
            KeyVO(_hasPressedKeys[param1]).last = getLastTimer();
         }
         if(_pressedKey.length == 0)
         {
            _double = false;
         }
      }
      
      public function get directionLR() : int
      {
         var _loc1_:int = 0;
         if(_pressedKey.length == 0)
         {
            return 0;
         }
         _loc1_ = 0;
         while(_loc1_ < _pressedKey.length)
         {
            if(_pressedKey[_loc1_] == 65 || _pressedKey[_loc1_] == 37)
            {
               return -1;
            }
            if(_pressedKey[_loc1_] == 68 || _pressedKey[_loc1_] == 39)
            {
               return 1;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function get directionUB() : int
      {
         var _loc1_:int = 0;
         if(_pressedKey.length == 0)
         {
            return 0;
         }
         _loc1_ = 0;
         while(_loc1_ < _pressedKey.length)
         {
            if(_pressedKey[_loc1_] == 87 || _pressedKey[_loc1_] == 38)
            {
               return -1;
            }
            if(_pressedKey[_loc1_] == 83 || _pressedKey[_loc1_] == 40)
            {
               return 1;
            }
            _loc1_++;
         }
         return 0;
      }
      
      public function get double() : Boolean
      {
         return _double;
      }
      
      public function resetDouble() : void
      {
         _double = false;
      }
      
      public function reset() : void
      {
         if(deleted)
         {
            return;
         }
         _pressedKey.splice(0,_pressedKey.length);
         _double = false;
      }
      
      public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:KeyVO = null;
         deleted = true;
         _loc2_ = 0;
         while(_loc2_ < _hasPressedKeys.length)
         {
            _loc1_ = _hasPressedKeys[_loc2_];
            _loc1_ = null;
            _loc2_++;
         }
         _hasPressedKeys.splice(0,_hasPressedKeys.length);
         _pressedKey.splice(0,_pressedKey.length);
         _double = false;
         _hasPressedKeys = null;
         _pressedKey = null;
      }
   }
}

