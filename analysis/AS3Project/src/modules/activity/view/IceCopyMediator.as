package modules.activity.view
{
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;
   
   public class IceCopyMediator extends EveryDayCopyMediator
   {
      
      public function IceCopyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new IceCopyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_zctz").addEventListener("click",onClick);
         _viewer.getBtn("btn_zdfb").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ICE_COPY","UPDATE_TIME_REPEAT"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_TIME_REPEAT":
               if(_viewer.parent)
               {
                  _viewer.updateActivity();
               }
               break;
            case "OPEN_ICE_COPY":
               container.addChild(_viewer);
               _viewer.setParam(param1.getBody());
         }
      }
   }
}

