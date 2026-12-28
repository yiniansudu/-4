package modules.createTeam.model
{
   import models.managers.EveryWeekManager;
   import models.proxys.RequestProxy;
   
   public class CreateTeamProxy extends RequestProxy
   {
      
      public static const NAME:String = "CreateTeamProxy";
      
      public function CreateTeamProxy(param1:String = null, param2:Object = null)
      {
         super("CreateTeamProxy",param2);
      }
      
      public function roomCreate(param1:Object) : void
      {
         sendMessage("scene.teamHandler.createTeamHorse",roomCreateBack,param1);
      }
      
      private function roomCreateBack(param1:Object) : void
      {
         // LocalServerMethod starts the single-player dungeon directly and
         // returns {code:200,id:...}. Only a room response can open the lobby.
         if(param1.room) facade.sendNotification("OPEN_CT_ROOM",param1.room);
      }
      
      public function roomJoin(param1:Object) : void
      {
         sendMessage("scene.teamHandler.joinTeamHorse",roomJoinBack,param1,roomJoinBack);
      }
      
      private function roomJoinBack(param1:Object) : void
      {
         if(param1.error)
         {
            if(param1.needPwd)
            {
               this.alert(0,param1.error);
            }
            else
            {
               facade.sendNotification("UPDATE_REMOVE_ROOM",param1.roomId);
            }
         }
      }
      
      public function roomJoinAuto(param1:Object) : void
      {
         sendMessage("room.awaitHandler.getAutoJoinAwaitRoom",roomJoinAutoBack,param1);
      }
      
      private function roomJoinAutoBack(param1:Object) : void
      {
         if(param1.info)
         {
            roomJoin({
               "id":param1.info.data.dungeonId,
               "roomId":param1.info.roomId
            });
         }
         else
         {
            this.alert(0,"暂未找到队伍，可自行创建队伍");
         }
      }
      
      public function roomSet(param1:Object) : void
      {
         sendMessage("room.awaitHandler.setForAwaitRoom",roomSetBack,param1);
      }
      
      private function roomSetBack(param1:Object) : void
      {
         trace(param1);
         this.alert(0,"设置成功");
      }
      
      public function roomExit(param1:Object) : void
      {
         sendMessage("room.awaitHandler.exitAwaitRoom",roomExitBack,param1);
      }
      
      private function roomExitBack(param1:Object) : void
      {
         trace(param1);
         facade.sendNotification("CLOSE_ROOM");
      }
      
      public function roomKick(param1:Object) : void
      {
         sendMessage("room.awaitHandler.kickOutAwaitRoom",roomKickBack,param1);
      }
      
      private function roomKickBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function roomSeek(param1:Object) : void
      {
         sendMessage("room.awaitHandler.seekRoom",roomSeekBack,param1);
      }
      
      private function roomSeekBack(param1:Object) : void
      {
         trace(param1);
         if(param1.info)
         {
            if(param1.info.lock == 0)
            {
               roomJoin({
                  "roomId":param1.info.roomId,
                  "id":param1.info.data.dungeonId
               });
            }
            else
            {
               facade.sendNotification("INPUT_PWD",param1.info);
            }
         }
      }
      
      public function roomChangeChildId(param1:Object) : void
      {
         sendMessage("scene.teamHandler.teamHorseChooseDungeon",roomChangeChildIdBack,param1);
      }
      
      private function roomChangeChildIdBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function roomChangeSeat(param1:Object) : void
      {
         sendMessage("room.awaitHandler.swapSeat",roomChangeSeatBack,param1);
      }
      
      private function roomChangeSeatBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function roomChangeSeat2(param1:Object) : void
      {
         sendMessage("room.awaitHandler.changeSeat",roomChangeSeatBack2,param1);
      }
      
      private function roomChangeSeatBack2(param1:Object) : void
      {
         trace(param1);
      }
      
      public function roomStatus(param1:Object) : void
      {
         sendMessage("room.awaitHandler.changePlayerStatus",roomStatusBack,param1);
      }
      
      private function roomStatusBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function roomList(param1:*) : void
      {
         sendMessage("room.awaitHandler.getAwaitRoomList",roomListBack,param1);
      }
      
      private function roomListBack(param1:Object) : void
      {
         facade.sendNotification("UPDATE_ROOM_LIST",param1.list);
      }
      
      public function battleStart(param1:*) : void
      {
         sendMessage("scene.teamHandler.startTeamHorse",battleStartBack,param1);
      }
      
      private function battleStartBack(param1:Object) : void
      {
         trace(param1);
      }
      
      public function buyCount(param1:*) : void
      {
         sendMessage("scene.copyHandler.buyTeamHorseBossRewardCnt",buyCountBack,param1);
      }
      
      private function buyCountBack(param1:Object) : void
      {
         EveryWeekManager.getIns().initData(param1);
         this.updateSaveData(param1);
         facade.sendNotification("UPDATE_REWARD_COUNT");
      }
   }
}

