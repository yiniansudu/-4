package modules.activity.view
{
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class EveryDayCopyMediator extends ActivityCopyMediator
   {
      
      public function EveryDayCopyMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new EveryDayCopyView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_zctz").addEventListener("click",onClick);
         _viewer.getBtn("btn_zdfb").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
         _viewer.newAddEventListener("OPEN_HDSD",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:SimpleButton = param1.currentTarget as SimpleButton;
         if(_loc2_.name == "btn_zctz")
         {
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_viewer.copyId,
               "YB":EveryDayCopyView(_viewer).pointTicket
            });
         }
         else if(_loc2_.name == "btn_zdfb")
         {
            _viewer.removeFromParent();
            facade.sendNotification("OPEN_EDCCHILD",_viewer.dataVo);
         }
      }
      
      override protected function closeMyself() : void
      {
         facade.sendNotification("CLOSE_MAIN");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_EVERYDAY_COPY","UPDATE_TIME_REPEAT"];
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
            case "OPEN_EVERYDAY_COPY":
               container.addChild(_viewer);
               _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         if(_viewer.getBtn("btn_zctz"))
         {
            _viewer.getBtn("btn_zctz").removeEventListener("click",onClick);
         }
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

