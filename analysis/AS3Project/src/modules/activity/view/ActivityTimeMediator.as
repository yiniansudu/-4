package modules.activity.view
{
   import models.managers.PlatformManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityTimeMediator extends ActivityChildMediator
   {
      
      public function ActivityTimeMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function initViewer() : void
      {
         _viewer = new ActivityTimeView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("TOPUP_RETURN_CZ",onSendMessage);
         _viewer.newAddEventListener("TOPUP_RETURN_XQ",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVITY_TIME","NF_UPDATE_POINT_TICKET"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_ACTIVITY_TIME":
               container.addChild(_viewer);
               _viewer.setData(param1.getBody());
               break;
            case "NF_UPDATE_POINT_TICKET":
               ActivityTimeView(_viewer).updateData(param1.getBody());
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "TOPUP_RETURN_CZ")
         {
            PlatformManager.getIns().goTopUp();
         }
         else
         {
            Unify.openWebByUrl(ActivityTimeView(_viewer).data.url);
         }
      }
   }
}

