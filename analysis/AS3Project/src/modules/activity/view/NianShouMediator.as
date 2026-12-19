package modules.activity.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class NianShouMediator extends Mediator
   {
      
      protected var _viewer:NianShouView;
      
      protected var container:Sprite;
      
      public function NianShouMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         init();
      }
      
      protected function init() : void
      {
         container = viewComponent as Sprite;
         _viewer = new NianShouView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_nssd").addEventListener("click",onClick);
         _viewer.newAddEventListener("GOTO_COPY",onSendMessage);
         _viewer.newAddEventListener("AGAIN_FIGHT",onSendMessage);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_nssd")
         {
            facade.sendNotification("CMD_CREATE_SHOP",11);
         }
         closeMyself();
      }
      
      protected function closeMyself() : void
      {
         facade.sendNotification("CLOSE_MAIN");
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(param1.type == "GOTO_COPY")
         {
            facade.sendNotification("cmdCreateBattle",param1.data);
            facade.sendNotification("CLOSE_MAIN");
         }
         else
         {
            _loc2_ = int(param1.data.copyId);
            _loc3_ = int(param1.data.YB);
            facade.sendNotification("AGAIN_FIGHT",{
               "copyId":_loc2_,
               "YB":_loc3_
            });
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_NIANSHOU"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_NIANSHOU" === _loc2_)
         {
            container.addChild(_viewer);
            _viewer.setData(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("ACCEPT_REWARD",onSendMessage);
         _viewer.newRemoveEventListener("CLOSE_ACTIVITY_CHILD",onSendMessage);
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.getBtn("btn_nssd").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

