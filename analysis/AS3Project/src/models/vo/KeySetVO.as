package models.vo
{
   import com.game.utils.VoBasic;
   import flash.utils.Dictionary;
   
   public class KeySetVO extends VoBasic
   {
      
      public static const SKILL_KEY1:Array = [89,85,73,79,76];
      
      public static const SKILL_KEY2:Array = [99,100,101,102,104];
      
      private var key:Dictionary = new Dictionary();
      
      public function KeySetVO()
      {
         super();
      }
      
      public function setKey(param1:uint, param2:int) : void
      {
         if(param2 == -1)
         {
            delete key[param1];
            return;
         }
         key[param1] = param2;
      }
      
      public function getActionByKey(param1:uint) : int
      {
         return key[param1];
      }
      
      public function getSkillActionByKey(param1:uint) : int
      {
         var _loc2_:int = int(key[param1]);
         if(_loc2_ == 71 || _loc2_ == 72 || _loc2_ == 73 || _loc2_ == 74 || _loc2_ == 75 || _loc2_ == 756)
         {
            return _loc2_;
         }
         return -1;
      }
      
      public function indexOf(param1:uint) : Boolean
      {
         return key.hasOwnProperty(param1);
      }
      
      public function getKeyCodeByAction(param1:uint) : int
      {
         if(param1 == 42 || param1 == 43 || param1 == 44 || param1 == 45)
         {
            param1 = 41;
         }
         for(var _loc2_:String in key)
         {
            if(key[_loc2_] == param1)
            {
               return int(_loc2_);
            }
         }
         return 0;
      }
      
      public function clone() : KeySetVO
      {
         var _loc2_:KeySetVO = new KeySetVO();
         var _loc1_:int;
         for(var devKey:* in this.key)
         {
            _loc1_ = int(devKey);
            _loc2_.setKey(_loc1_,this.key[_loc1_]);
         }
         return _loc2_;
      }
   }
}

