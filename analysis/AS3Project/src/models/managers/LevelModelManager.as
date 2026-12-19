package models.managers
{
   import com.game.utils.Singleton;
   import flash.utils.Dictionary;
   import models.configs.CombineConditionConfigVO;
   import models.configs.CombineConfigVO;
   import models.configs.LevelConfigVO;
   import models.proxys.LevelConfigProxy;
   
   public class LevelModelManager extends Singleton
   {
      
      private var _autoGoMapId:int;
      
      private var _isInitLevelModel:Boolean = false;
      
      private var _nowMapID:int = -1;
      
      private var _maps:Dictionary = new Dictionary();
      
      private var _levels:Vector.<LevelConfigVO>;
      
      private var _Tickets:Dictionary;
      
      private var _combineConfigs:Vector.<CombineConfigVO>;
      
      private var _combineConditionConfigs:Vector.<CombineConditionConfigVO>;
      
      private var _copyHistory:Array;
      
      public function LevelModelManager()
      {
         super();
         _levels = new Vector.<LevelConfigVO>();
         _combineConditionConfigs = new Vector.<CombineConditionConfigVO>();
         _combineConfigs = new Vector.<CombineConfigVO>();
      }
      
      public static function getIns() : LevelModelManager
      {
         return Singleton.getIns(LevelModelManager);
      }
      
      public function get combineConfigs() : Vector.<CombineConfigVO>
      {
         return _combineConfigs;
      }
      
      public function get Tickets() : Dictionary
      {
         return _Tickets;
      }
      
      public function addLevelConfig(param1:LevelConfigVO) : void
      {
         _levels.push(param1);
      }
      
      public function getLevelByID(param1:int) : LevelConfigVO
      {
         var _loc4_:int = 0;
         var _loc2_:LevelConfigVO = null;
         _loc4_ = 0;
         while(_loc4_ < _levels.length)
         {
            _loc2_ = _levels[_loc4_];
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
            _loc4_++;
         }
         var _loc3_:LevelConfigVO = LevelConfigProxy.getLevelConfigVOById(param1);
         if(_loc3_)
         {
            _levels.push(_loc3_);
            return _loc3_;
         }
         return null;
      }
      
      public function getShareDungeonNum(param1:int) : int
      {
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc7_:LevelConfigVO = null;
         var _loc5_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(param1);
         var _loc3_:int = _loc5_.dailyCountMax;
         var _loc6_:int = 0;
         if(_loc5_.shareDungeonID)
         {
            _loc4_ = _loc5_.shareDungeonID.split(";");
            _loc8_ = 0;
            while(_loc8_ < _loc4_.length)
            {
               _loc7_ = LevelModelManager.getIns().getLevelByID(_loc4_[_loc8_]);
               _loc6_ += _loc7_.dailyCount;
               _loc8_++;
            }
         }
         else
         {
            _loc6_ = _loc5_.dailyCount;
         }
         var _loc2_:int = _loc3_ - _loc6_;
         return _loc2_ <= 0 ? 0 : _loc2_;
      }
      
      public function updateLevelHistory(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc3_:LevelConfigVO = null;
         var _loc2_:LevelConfigVO = null;
         _copyHistory = param1;
         _loc5_ = 0;
         while(_loc5_ < _levels.length)
         {
            _levels[_loc5_].passNum = 0;
            _levels[_loc5_].dailyCount = 0;
            _levels[_loc5_].level = 1;
            _levels[_loc5_].oldPass = 0;
            _loc5_++;
         }
         for each(var _loc4_:Object in param1)
         {
            _loc3_ = getLevelByID(_loc4_.id);
            if(!_loc3_)
            {
               throw new Error("updateLevelHistory-Dungeon表找不到" + _loc4_.id);
            }
            _loc3_.passNum = _loc4_.num;
            _loc3_.dailyCount = _loc4_.num;
            _loc3_.level = _loc4_.hasOwnProperty("level") ? _loc4_.level : 1;
            _loc3_.oldPass = _loc4_.num;
            if(_loc3_.specialDoor > 0)
            {
               _loc2_ = getLevelByID(_loc3_.specialDoor);
               if(_loc2_.id != 2001)
               {
                  _loc2_.passNum = _loc4_.num;
               }
            }
         }
      }
      
      public function getLevelByLevel(param1:int, param2:int) : LevelConfigVO
      {
         return null;
      }
      
      public function getAllPassLevel() : Vector.<LevelConfigVO>
      {
         var _loc3_:int = 0;
         var _loc2_:LevelConfigVO = null;
         var _loc1_:Vector.<LevelConfigVO> = new Vector.<LevelConfigVO>();
         _loc3_ = 0;
         while(_loc3_ < _levels.length)
         {
            _loc2_ = _levels[_loc3_];
            if(_loc2_.passNum > 0)
            {
               _loc1_.push(_loc2_);
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function addCombineConfig(param1:CombineConfigVO) : void
      {
         _combineConfigs.push(param1);
      }
      
      public function addCombineConditionConfig(param1:CombineConditionConfigVO) : void
      {
         _combineConditionConfigs.push(param1);
      }
      
      public function getCopyHistoryById(param1:Number) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(_copyHistory.length);
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            if(_copyHistory[_loc3_].id == param1)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}

