package models.managers
{
   import com.game.utils.Singleton;
   import models.vo.TeamVO;
   
   public class TeamModelManager extends Singleton
   {
      
      private var _teams:Vector.<TeamVO>;
      
      public function TeamModelManager()
      {
         super();
      }
      
      public static function getIns() : TeamModelManager
      {
         return Singleton.getIns(TeamModelManager);
      }
      
      public function get teams() : Vector.<TeamVO>
      {
         return _teams;
      }
      
      public function initTeamList(param1:Array) : void
      {
         var _loc3_:int = 0;
         var _loc2_:TeamVO = null;
         _loc3_ = 0;
         _loc2_ = null;
         _teams = new Vector.<TeamVO>();
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            _loc2_ = new TeamVO();
            _loc2_.buildFromObject(param1[_loc3_]);
            _teams.push(_loc2_);
            _loc3_++;
         }
      }
      
      public function onJoin(param1:Object) : TeamVO
      {
         return addTeam(param1);
      }
      
      public function onPlayerJoinRoom(param1:Object) : TeamVO
      {
         return addTeam(param1);
      }
      
      public function onPlayerLeaveWaitingRoom(param1:Object) : TeamVO
      {
         return addTeam(param1);
      }
      
      public function addTeam(param1:Object) : TeamVO
      {
         var _loc2_:TeamVO = new TeamVO();
         _loc2_.buildFromObject(param1);
         _teams.push(_loc2_);
         return _loc2_;
      }
      
      public function onPlayerKickOutWaitingRoom(param1:Object) : TeamVO
      {
         for each(var _loc2_:TeamVO in _teams)
         {
            if(_loc2_.roomId == param1.roomId)
            {
               _loc2_.RemovePlayerId(param1.kickOutPlayerId);
               return _loc2_;
            }
         }
         return null;
      }
   }
}

