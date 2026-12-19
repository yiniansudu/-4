package modules.fishing
{
   import modules.BasicMediator;
   import modules.fishing.model.FishingProxy;
   import modules.fishing.view.FishGameMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FishingMediator extends BasicMediator
   {
      
      private var devLocal_viewer:FishingModule;
      
      private var proxy:FishingProxy;
      
      private var param:Object;
      
      private var isOpenGame:Boolean;
      
      public function FishingMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as FishingModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.dataType == "1")
         {
            proxy.getReward({"qId":param1.data.id});
         }
         else if(param1.dataType == "2")
         {
            proxy.progressReward(param1.data);
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new FishingProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new FishGameMediator("FISH_GAME_MEDIATOR",viewComponent,moduleName));
         proxy.getInfo({});
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
         else if(param1 == "btn_start")
         {
            facade.sendNotification("OPEN_FISH_GAME");
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         isOpenGame = false;
         devLocal_viewer.visible = false;
         if(param1 && param1.paramData == "fishingPlay")
         {
            isOpenGame = true;
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_REWARD");
         nameList.push("FISH_INIT_DATA");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "UPDATE_REWARD":
               devLocal_viewer.update();
               break;
            case "FISH_INIT_DATA":
               devLocal_viewer.visible = true;
               if(isOpenGame)
               {
                  facade.sendNotification("OPEN_FISH_GAME");
               }
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("FISH_GAME_MEDIATOR");
         facade.sendNotification("UPDATE_LIGHT_BY_NAME","fishing");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

