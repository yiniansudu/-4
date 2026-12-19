package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ActivityCopyMediator extends Mediator
   {
      
      protected var _viewer:ActivityCopyView;
      
      protected var container:Sprite;
      
      public function ActivityCopyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new ActivityCopyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
         _viewer.newAddEventListener("CLOSE_ACTIVITY_CHILD",onSendMessage);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         closeMyself();
      }
      
      protected function closeMyself() : void
      {
         _viewer.removeFromParent();
         facade.sendNotification("SHOW_MAIN_PANEL");
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         if(param1.type == "GOTO_COPY")
         {
            facade.sendNotification("cmdCreateBattle",param1.data);
            facade.sendNotification("CLOSE_MAIN");
         }
         else if(param1.type == "CLOSE_ACTIVITY_CHILD")
         {
            closeMyself();
         }
         else if(param1.type == "OPEN_HDSD")
         {
            facade.sendNotification("CLOSE_MAIN");
            facade.sendNotification("CMD_CREATE_SHOP",7);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVITY_COPY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ACTIVITY_COPY" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("ACCEPT_REWARD",onSendMessage);
         _viewer.newRemoveEventListener("CLOSE_ACTIVITY_CHILD",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

