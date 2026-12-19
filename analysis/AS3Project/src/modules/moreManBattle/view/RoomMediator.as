package modules.moreManBattle.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class RoomMediator extends Mediator
   {
      
      private var _viewer:RoomView;
      
      private var container:Sprite;
      
      public function RoomMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new RoomView();
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         trace(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ROOM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_ROOM" === _loc2_)
         {
            container.addChild(_viewer);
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

