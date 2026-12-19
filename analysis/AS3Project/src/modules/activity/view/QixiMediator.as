package modules.activity.view
{
   import flash.display.Sprite;
   import org.puremvc.as3.interfaces.INotification;
   
   public class QixiMediator extends EveryDayCopyMediator
   {
      
      public function QixiMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      override protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new QixiView();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
         _viewer.getBtn("btn_zctz").addEventListener("click",onClick);
         _viewer.getBtn("btn_zdfb").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_QIXI"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_QIXI" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
   }
}

