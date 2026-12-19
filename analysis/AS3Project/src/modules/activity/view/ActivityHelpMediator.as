package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ActivityHelpMediator extends ActivityCopyMediator
   {
      
      public function ActivityHelpMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new ActivityHelpView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         _viewer.removeLoadAction();
         container.removeChild(_viewer);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ACTIVITY_HELP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ACTIVITY_HELP" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

