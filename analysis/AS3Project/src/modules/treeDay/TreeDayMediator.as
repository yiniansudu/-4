package modules.treeDay
{
   import modules.BasicMediator;
   import modules.treeDay.model.TreeDayProxy;
   import modules.treeDay.view.TreeDayGameMediator;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeDayMediator extends BasicMediator
   {
      
      private var devLocal_viewer:TreeDayModule;
      
      private var proxy:TreeDayProxy;
      
      private var param:Object;
      
      public function TreeDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as TreeDayModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_TD_GAME",param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new TreeDayProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new TreeDayGameMediator("TD_GAME_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               removeMySelf();
               break;
            case "btn_test":
               openGame(0);
               break;
            case "btn_play":
               openGame(1);
               break;
            case "btn_replay":
               openGame(1);
               break;
            case "btn_shop":
               openShop();
         }
      }
      
      private function openShop() : void
      {
         facade.sendNotification("CMD_CREATE_SHOP",19);
      }
      
      private function openGame(param1:int) : void
      {
         var type:int = param1;
         var send:* = function(param1:int):void
         {
            proxy.start({"gem":param1});
         };
         if(type == 1)
         {
            if(devLocal_viewer.number == 0)
            {
               devLocal_viewer.againSure(0,Unify.tip(292,TreeDayProxy.helpVo.challengeAgainPointTicket)).backFunction = function():void
               {
                  send(1);
               };
            }
            else
            {
               send(0);
            }
         }
         else
         {
            facade.sendNotification("OPEN_TD_GAME",0);
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_ITEM");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("UPDATE_ITEM" === _loc2_)
         {
            devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("TD_GAME_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

