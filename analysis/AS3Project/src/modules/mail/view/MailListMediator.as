package modules.mail.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.soul.model.SoulProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MailListMediator extends EventMediator
   {
      
      protected var viewer:MailListView = new MailListView();
      
      protected var proxy:SoulProxy;
      
      public function MailListMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         container.addChild(viewer);
         viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("MAIL_SELECT",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["MAIL_UPDATE_STATUS","MAIL_UPDATE_REMOVE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "MAIL_UPDATE_STATUS":
               viewer.setStatus(1);
               break;
            case "MAIL_UPDATE_REMOVE":
               viewer.updateData();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

