package modules.moduleNotice
{
   import modules.BasicMediator;
   import modules.moduleNotice.model.MNProxy;
   import modules.moduleNotice.utils.MNConst;
   import modules.moduleNotice.view.MNMoreMediator;
   import modules.moduleNotice.view.MNOneMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ModuleNoticeMediator extends BasicMediator
   {
      
      private var devLocal_viewer:ModuleNoticeModule;
      
      public function ModuleNoticeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as ModuleNoticeModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("OPEN_MN_MORE");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new MNProxy("MNProxy"));
         facade.registerMediator(new MNMoreMediator("MN_MORE_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new MNOneMediator("MN_ONE_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push(MNConst.UPDATE_MAIN);
         nameList.push("UPDATE_MORE");
         nameList.push(MNConst.CLOSE_MAIN);
         nameList.push("CMD_CLEAR_DATA");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "CMD_CLEAR_DATA":
               devLocal_viewer.visible = false;
               break;
            case MNConst.UPDATE_MAIN:
            case "UPDATE_MORE":
               devLocal_viewer.visible = true;
               devLocal_viewer.update();
               break;
            case MNConst.CLOSE_MAIN:
               this.removeMySelf();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("MNProxy");
         facade.removeMediator("MN_MORE_MEDIATOR");
         facade.removeMediator("MN_ONE_MEDIATOR");
         devLocal_viewer.destroy();
      }
   }
}

