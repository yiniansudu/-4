package modules.arena.model
{
   import com.game.utils.Singleton;
   import models.managers.UserModelManager;
   
   public class ArenaModelManager extends Singleton
   {
      
      public var userArenaInfo:Object;
      
      private var _currentRank:Object;
      
      public function ArenaModelManager()
      {
         super();
      }
      
      public static function getIns() : ArenaModelManager
      {
         return Singleton.getIns(ArenaModelManager);
      }
      
      public static function get isDouble() : Boolean
      {
         return UserModelManager.getIns().getCurretPlayerInfo().p2 == null ? false : true;
      }
      
      public static function get ARENA_APPLY() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.applyArena";
         }
         return "scene.rankHandler.applyArena";
      }
      
      public static function get ARENA_RANK_INFO() : String
      {
         if(isDouble)
         {
            return "rank.rankDoubleHandler.getRankInfo";
         }
         return "rank.rankHandler.getRankInfo";
      }
      
      public static function get ARENA_RIVAL_INFO() : String
      {
         if(isDouble)
         {
            return "rank.rankDoubleHandler.getRivalInfo";
         }
         return "rank.rankHandler.getRivalInfo";
      }
      
      public static function get ARENA_UPDATE_FIGHT() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.updateCurAtkPoint";
         }
         return "scene.rankHandler.updateCurAtkPoint";
      }
      
      public static function get ARENA_USER_INFO() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.getCurRecordRankInfo";
         }
         return "scene.rankHandler.getCurRecordRankInfo";
      }
      
      public static function get ARENA_BEGIN_FIGHT() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.beginBattle";
         }
         return "scene.rankHandler.beginBattle";
      }
      
      public static function get ARENA_END_FIGHT() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.endBattle";
         }
         return "scene.rankHandler.endBattle";
      }
      
      public static function get ARENA_REWARD() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.getArenaReward";
         }
         return "scene.rankHandler.getArenaReward";
      }
      
      public static function get ARENA_FINT_NUM() : String
      {
         if(isDouble)
         {
            return "scene.rankDoubleHandler.findCurArenaNum";
         }
         return "scene.rankHandler.findCurArenaNum";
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
      
      public function get myRank() : int
      {
         if(userArenaInfo)
         {
            return userArenaInfo.rank;
         }
         return 0;
      }
   }
}

