package modules.neZhaNew
{
   import modules.BasicMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import modules.neZhaNew.view.NZBuffMediator;
   import modules.neZhaNew.view.NZOnlineMediator;
   import modules.neZhaNew.view.NZShopMediator;
   import modules.neZhaNew.view.NZTaskMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NeZhaNewMediator extends BasicMediator
   {
      
      private var devLocal_viewer:NeZhaNewModule;
      
      private var proxy:NeZhaNewProxy;
      
      private var param:Object;
      
      public function NeZhaNewMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as NeZhaNewModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("NZ_BUFF_OPEN");
               break;
            case 1:
               facade.sendNotification("NZ_TASK_OPEN");
               break;
            case 2:
               facade.sendNotification("NZ_NZ_ONLINE");
               break;
            case 3:
               facade.sendNotification("NZ_SHOP_OPEN");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new NeZhaNewProxy("NeZhaNewProxy");
         facade.registerProxy(proxy);
         facade.registerMediator(new NZBuffMediator("NZ_BUFF",viewComponent,moduleName));
         facade.registerMediator(new NZOnlineMediator("NZ_ONLINE",viewComponent,moduleName));
         facade.registerMediator(new NZShopMediator("NZ_SHOP",viewComponent,moduleName));
         facade.registerMediator(new NZTaskMediator("NZ_TASK",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("NF_UPDATE_BUFF_SCENE");
         nameList.push("UPDATE_REWARD");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "NF_UPDATE_BUFF_SCENE":
            case "UPDATE_REWARD":
               break;
            default:
               return;
         }
         devLocal_viewer.update();
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("NeZhaNewProxy");
         facade.removeMediator("NZ_BUFF");
         facade.removeMediator("NZ_ONLINE");
         facade.removeMediator("NZ_SHOP");
         facade.removeMediator("NZ_TASK");
         this.updateToolRight();
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

