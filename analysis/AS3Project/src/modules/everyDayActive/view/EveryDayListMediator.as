package modules.everyDayActive.view
{
   import flash.display.Sprite;
   import modules.everyDayActive.model.EveryDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class EveryDayListMediator extends Mediator
   {
      
      private var _viewer:EveryDayListView;
      
      private var container:Sprite;
      
      private var proxy:EveryDayProxy;
      
      public function EveryDayListMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new EveryDayListView();
         container.addChild(_viewer);
         proxy = facade.retrieveProxy("EveryDayProxy") as EveryDayProxy;
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.type == 0)
         {
            proxy.getActivePoint(_loc2_);
         }
         else
         {
            proxy.openModule(_loc2_.vo,_loc2_.module,_loc2_.moduleChild);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["EVERY_DAY_ACTION_UPDATE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("EVERY_DAY_ACTION_UPDATE" === _loc2_)
         {
            _viewer.setData(proxy.everyDayVo);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

