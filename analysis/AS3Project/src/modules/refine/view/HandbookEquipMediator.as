package modules.refine.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class HandbookEquipMediator extends Mediator
   {
      
      private var _viewer:HandbookEquipView;
      
      private var container:Sprite;
      
      public function HandbookEquipMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new HandbookEquipView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.newAddEventListener("event-click",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var e:MoonEvent = param1;
         facade.sendNotification("CMD_OPEN_COMPOUND",e.data);
         _viewer.x = 2000;
         setTimeout((function():*
         {
            var delay:Function;
            return delay = function():void
            {
               _viewer.x = 0;
               _viewer.removeFromParent();
            };
         })(),100);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         _viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_HANDBOOK_EQUIP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_HANDBOOK_EQUIP" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.newRemoveEventListener("event-click",onSendMessage);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

