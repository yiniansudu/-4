package modules.createTeam
{
   import modules.BasicMediator;
   import modules.createTeam.controller.PingRoomCmd;
   import modules.createTeam.model.CreateTeamManager;
   import modules.createTeam.model.CreateTeamProxy;
   import modules.createTeam.view.CreateTeamLobbyMediator;
   import modules.createTeam.view.CreateTeamRoomMediator;
   import modules.createTeam.view.componet.RoomCreate;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CreateTeamMediator extends BasicMediator
   {
      
      private var devLocal_viewer:CreateTeamModule;
      
      private var proxy:CreateTeamProxy;
      
      private var param:Object;
      
      private var roomCreate:RoomCreate;
      
      public function CreateTeamMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as CreateTeamModule;
         CreateTeamManager.getIns().initData();
         roomCreate = new RoomCreate(param1);
         roomCreate.newAddEventListener("event-click",onSendMessage);
         CreateTeamManager.getIns().initData();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.roomCreate({"id":param1.data});
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new CreateTeamProxy();
         facade.registerProxy(proxy);
         facade.registerCommand("CMD_PING_ROOM",PingRoomCmd);
         facade.registerMediator(new CreateTeamRoomMediator("CT_ROOM_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new CreateTeamLobbyMediator("CT_LOBBY_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var btnName:String = param1;
         var needBagNum:int = 1;
         var emptyNum:int = Unify.itemBgEmptyNum;
         if(btnName == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(btnName == "btnCreate")
         {
            if(emptyNum >= needBagNum)
            {
               devLocal_viewer.addChild(roomCreate);
               roomCreate.check();
            }
            else
            {
               devLocal_viewer.alert(272);
            }
         }
         else if(btnName == "btnJoin")
         {
            if(emptyNum >= needBagNum)
            {
               facade.sendNotification("OPEN_CT_LOBBY");
            }
            else
            {
               devLocal_viewer.alert(272);
            }
         }
         else if(btnName == "btnAdd")
         {
            proxy.againSure(0,"确定花费" + CreateTeamManager.getIns().helpVo.ticket + "点券购买奖励次数吗？").backFunction = function():void
            {
               proxy.buyCount({});
            };
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("onTeamHorseStart");
         nameList.push("UPDATE_REWARD_COUNT");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "onTeamHorseStart":
               this.removeMySelf();
               break;
            case "UPDATE_REWARD_COUNT":
               devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("CMD_CREATE_CHAT","close");
         facade.removeProxy("CreateTeamProxy");
         facade.removeCommand("CMD_PING_ROOM");
         facade.removeMediator("CT_LOBBY_MEDIATOR");
         facade.removeMediator("CT_ROOM_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

