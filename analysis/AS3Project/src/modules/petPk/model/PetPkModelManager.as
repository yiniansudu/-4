package modules.petPk.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   import modules.pet.model.PetModelManager;
   
   public class PetPkModelManager extends Singleton
   {
      
      public var userArenaInfo:Object;
      
      private var _currentRank:Object;
      
      public var entityIds:Array = [];
      
      public function PetPkModelManager()
      {
         super();
      }
      
      public static function getIns() : PetPkModelManager
      {
         return Singleton.getIns(PetPkModelManager);
      }
      
      public static function get isDouble() : Boolean
      {
         return UserModelManager.getIns().getCurretPlayerInfo().p2 == null ? false : true;
      }
      
      public static function get ARENA_APPLY() : String
      {
         return "scene.rankPetHandler.applyArena";
      }
      
      public static function get ARENA_RANK_INFO() : String
      {
         return "rank.rankPetHandler.getRankInfo";
      }
      
      public static function get ARENA_RIVAL_INFO() : String
      {
         return "rank.rankPetHandler.getRivalInfo";
      }
      
      public static function get ARENA_UPDATE_FIGHT() : String
      {
         return "scene.rankPetHandler.updateCurAtkPoint";
      }
      
      public static function get ARENA_USER_INFO() : String
      {
         return "scene.rankPetHandler.getCurRecordRankInfo";
      }
      
      public static function get ARENA_BEGIN_FIGHT() : String
      {
         return "scene.rankPetHandler.beginBattle";
      }
      
      public static function get ARENA_END_FIGHT() : String
      {
         return "scene.rankPetHandler.endBattle";
      }
      
      public static function get ARENA_REWARD() : String
      {
         return "scene.rankPetHandler.getArenaReward";
      }
      
      public static function get ARENA_FINT_NUM() : String
      {
         return "scene.rankPetHandler.findCurArenaNum";
      }
      
      public function get currentRank() : Object
      {
         return _currentRank;
      }
      
      public function removeCurrentRank() : void
      {
         _currentRank = null;
      }
      
      public function setCurrentRank(param1:Object, param2:int) : void
      {
         if(userArenaInfo.currentArenaNum == param2)
         {
            _currentRank = param1;
         }
      }
      
      public function removeEntityIds() : void
      {
         entityIds.length = 0;
      }
      
      public function initEntityIds(param1:Array) : void
      {
      }
      
      public function getPetDataByEid(param1:String) : Object
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Array = PetModelManager.getIns().getPetPkArray();
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            if(_loc4_[_loc3_].entityId == param1)
            {
               _loc2_ = _loc4_[_loc3_];
            }
            _loc3_++;
         }
         return _loc2_;
      }
   }
}

