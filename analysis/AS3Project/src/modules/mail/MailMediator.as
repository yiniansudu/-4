package modules.mail
{
   import modules.MediatorBasic;
   import modules.mail.model.MailProxy;
   import modules.mail.view.MailListMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MailMediator extends MediatorBasic
   {
      
      private var devLocal_viewer:MailModule;
      
      private var proxy:MailProxy;
      
      private var param:Object;
      
      public function MailMediator(param1:String = null, param2:Object = null)
      {
         NAME = "mail";
         super(NAME,param2);
      }
      
      override public function onRegister() : void
      {
         devLocal_viewer = viewComponent as MailModule;
         devLocal_viewer.newAddEventListener("event-click",onSendMessage);
         this.addSimpleteButtonEvent();
         super.onRegister();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         proxy.getRewardAndRemoveMail(param1.data);
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new MailProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new MailListMediator("MAIL_LIST_MEDIATOR",viewComponent,moduleName));
      }
      
      private function checkMailData() : void
      {
         devLocal_viewer.hideShowNoData();
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["MAIL_SELECT","MAIL_UPDATE_REMOVE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         switch(param1.getName())
         {
            case "MAIL_SELECT":
               _loc2_ = param1.getBody();
               devLocal_viewer.setData(_loc2_);
               proxy.changeStatus(_loc2_);
               break;
            case "MAIL_UPDATE_REMOVE":
               devLocal_viewer.devUpdateMail();
               checkMailData();
         }
      }
      
      override public function onRemove() : void
      {
         facade.sendNotification("UPDATE_MAIL");
         facade.removeProxy("MailProxy");
         facade.removeMediator("MAIL_LIST_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

