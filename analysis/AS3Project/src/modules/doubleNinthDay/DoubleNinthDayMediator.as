package modules.doubleNinthDay
{
   import modules.BasicMediator;
   import modules.doubleNinthDay.model.DNDProxy;
   import modules.doubleNinthDay.view.DNDAdvanceMediator;
   import modules.doubleNinthDay.view.DNDBuffMediator;
   import modules.doubleNinthDay.view.DNDSignInMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DoubleNinthDayMediator extends BasicMediator
   {
      
      private var devLocal_viewer:DoubleNinthDayModule;
      
      private var proxy:DNDProxy;
      
      private var param:Object;
      
      public function DoubleNinthDayMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as DoubleNinthDayModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         switch(param1.data)
         {
            case 0:
               facade.sendNotification("OPEN_SIGNIN");
               break;
            case 1:
               facade.sendNotification("OPEN_BUFF");
               break;
            case 2:
               facade.sendNotification("OPEN_ADVANCE");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new DNDProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new DNDSignInMediator("MED_SIGNIN",viewComponent,moduleName));
         facade.registerMediator(new DNDBuffMediator("MED_BUFF",viewComponent,moduleName));
         facade.registerMediator(new DNDAdvanceMediator("MED_ADVANCE",viewComponent,moduleName));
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
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("PetElfProxy");
         facade.removeMediator("MED_SIGNIN");
         facade.removeMediator("MED_BUFF");
         facade.removeMediator("MED_ADVANCE");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

