package modules.createTeam.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.createTeam.model.CreateTeamManager;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.createTeam.view.componet.RoomInput;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamLobbyMediator extends EventMediator
   {
      
      protected var viewer:CreateTeamLobbyView = new CreateTeamLobbyView();
      
      protected var proxy:CreateTeamProxy;
      
      protected var roomInput:RoomInput;
      
      protected var roomParam:Object;
      
      public function CreateTeamLobbyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("CreateTeamProxy") as CreateTeamProxy;
         roomInput = new RoomInput(param3);
         roomInput.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:Object = null;
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
         else if(param1 == "btnFind")
         {
            viewer.addChild(roomInput);
            roomInput.setTitle(0);
         }
         else if(param1 == "btnAuto")
         {
            _loc2_ = {
               "type":"teamHorse",
               "id":viewer.getBattleId(),
               "fightPower":CreateTeamManager.getIns().p1Fight
            };
            proxy.roomJoinAuto(_loc2_);
            viewer.addCover(1);
         }
         else if(param1 == "btnCreate")
         {
            proxy.roomCreate({"id":viewer.getBattleId()});
         }
         else if(param1 == "btnRefresh")
         {
            request();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(param1.currentTarget == viewer)
         {
            if(_loc2_.lock)
            {
               roomInput.setTitle(1);
               viewer.addChild(roomInput);
               roomParam = _loc2_;
            }
            else
            {
               proxy.roomJoin(_loc2_);
            }
            return;
         }
         if(_loc2_.state == 0)
         {
            proxy.roomSeek({"roomId":_loc2_.id});
         }
         else
         {
            roomParam["pwd"] = _loc2_.id;
            proxy.roomJoin(roomParam);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_CT_LOBBY","UPDATE_ROOM_LIST","onPlayerJoinAwaitRoom","UPDATE_REMOVE_ROOM","INPUT_PWD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_CT_LOBBY":
               container.addChild(viewer);
               if(viewer.canRequest)
               {
                  request();
               }
               break;
            case "UPDATE_ROOM_LIST":
               viewer.setData(param1.getBody());
               break;
            case "onPlayerJoinAwaitRoom":
               viewer.removeFromParent();
               break;
            case "UPDATE_REMOVE_ROOM":
               if(viewer.parent)
               {
                  viewer.removeRoom(_loc2_);
               }
               break;
            case "INPUT_PWD":
               if(_loc2_.lock)
               {
                  roomInput.setTitle(1);
                  viewer.addChild(roomInput);
                  roomParam = {
                     "lock":_loc2_.lock,
                     "roomId":_loc2_.roomId,
                     "id":_loc2_.data.dungeonId
                  };
               }
         }
      }
      
      private function request() : void
      {
         proxy.roomList({
            "type":"teamHorse",
            "index":0,
            "limit":24
         });
      }
   }
}

