package modules.createTeam.view
{
   import com.ywxgame.models.manager.EventManager;
   import flash.display.Sprite;
   import flash.utils.setTimeout;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.createTeam.view.componet.RoomSet;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamRoomMediator extends EventMediator
   {
      
      protected var viewer:CreateTeamRoomView = new CreateTeamRoomView();
      
      protected var proxy:CreateTeamProxy;
      
      protected var roomSet:RoomSet;
      
      public function CreateTeamRoomMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
         roomSet = new RoomSet(param3);
         roomSet.newAddEventListener("event-click",onRoomSet);
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("change",onRoleItem);
         viewer.newAddEventListener("event-up",onRoleItem);
         EventManager.on("onServerClose",viewer.removeFromParent);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            proxy.roomExit(viewer.param);
         }
         else if(param1 == "btnCopy")
         {
            viewer.copyRoomId();
         }
         else if(param1 == "btnSet")
         {
            viewer.addChild(roomSet);
            roomSet.setData(viewer.setRoomData);
         }
      }
      
      protected function onRoleItem(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(param1.type == "event-up")
         {
            proxy.roomChangeSeat(_loc2_);
         }
         else if(param1.type == "change")
         {
            if(_loc2_.type == "kick")
            {
               proxy.roomKick(_loc2_);
            }
            else if(_loc2_.type == "change")
            {
               proxy.roomChangeChildId(_loc2_);
            }
            else if(_loc2_.type == "add")
            {
               proxy.roomChangeSeat2(_loc2_);
            }
         }
      }
      
      protected function onRoomSet(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["roomId"] = viewer.param.roomId;
         viewer.changeRoomSet(_loc2_);
         proxy.roomSet(_loc2_);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_["roomId"] = viewer.param.roomId;
         if(_loc2_.type == "ready")
         {
            proxy.roomStatus(_loc2_);
         }
         else if(_loc2_.type == "start")
         {
            proxy.battleStart(_loc2_);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CT_ROOM","onPlayerJoinAwaitRoom","onPlayerLeaveAwaitRoom","onKickOutAwaitRoom","onPlayerChangeStatus","onPlayerChangeSeat","onTeamHorseDungeonChange","onPingAwaitRoom","CLOSE_ROOM"];
      }
      
      private function intoRoom(param1:Object) : void
      {
         container.addChild(viewer);
         viewer.setData(param1);
         if(!roomSet.parent)
         {
            roomSet.clearData();
         }
         loopTime();
         facade.sendNotification("CMD_CREATE_CHAT","createTeam",param1.roomId);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_CT_ROOM":
               this.intoRoom(_loc2_);
               break;
            case "CLOSE_ROOM":
               this.closeRoom();
               break;
            case "onPlayerJoinAwaitRoom":
               intoRoom(_loc2_.room);
               break;
            case "onPlayerChangeStatus":
            case "onPlayerChangeSeat":
            case "onTeamHorseDungeonChange":
               viewer.setData(_loc2_.room);
               break;
            case "onPlayerLeaveAwaitRoom":
               viewer.setData(_loc2_.room);
               break;
            case "onKickOutAwaitRoom":
               this.closeRoom();
               viewer.alert(0,"你已被移出队伍");
               break;
            case "onPingAwaitRoom":
               if(viewer.parent)
               {
                  viewer.updateWeb(param1.getBody());
               }
         }
      }
      
      private function closeRoom() : void
      {
         if(viewer.parent)
         {
            viewer.closeRoom();
            facade.sendNotification("CMD_CREATE_CHAT","close");
         }
      }
      
      private function loopTime() : void
      {
         if(viewer && viewer.parent)
         {
            facade.sendNotification("CMD_PING_ROOM",{"roomId":viewer.param.roomId});
            setTimeout(loopTime,5000);
         }
      }
   }
}

