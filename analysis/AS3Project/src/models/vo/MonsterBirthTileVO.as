package models.vo
{
   import com.game.utils.VoBasic;
   
   public class MonsterBirthTileVO extends VoBasic
   {
      
      public var birthInterval:Number;
      
      public var dropIds:Array;
      
      public var level:uint;
      
      public var monsterId:uint;
      
      public var view:int;
      
      public var monsterIdLevel:Object;
      
      public var type:String;
      
      public function MonsterBirthTileVO()
      {
         super();
      }
      
      override public function buildFromObject(param1:Object) : void
      {
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         super.buildFromObject(param1);
         monsterIdLevel = {};
         var _loc2_:String = param1.monsterIdLevel;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Array = _loc2_.split(";");
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            _loc2_ = _loc3_[_loc6_];
            _loc4_ = _loc2_.split("=");
            _loc5_ = _loc4_[0].split("-");
            monsterIdLevel[_loc5_[0]] = _loc4_[1];
            monsterIdLevel[_loc5_[1]] = _loc4_[1];
            _loc6_++;
         }
      }
      
      public function getMonsterId(param1:int, param2:int) : int
      {
         var _loc5_:int = 0;
         var _loc4_:Array = [];
         for(var _loc3_:String in monsterIdLevel)
         {
            if(param1 <= int(_loc3_))
            {
               _loc4_.push(int(_loc3_));
            }
         }
         if(_loc4_.length > 0)
         {
            _loc4_.sort(16);
            param2 = int(monsterIdLevel[String(_loc4_[0])]);
         }
         _loc4_ = null;
         return param2;
      }
   }
}

