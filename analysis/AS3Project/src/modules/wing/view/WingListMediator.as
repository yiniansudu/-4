package modules.wing.view
{
   import flash.display.Sprite;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class WingListMediator extends Mediator
   {
      
      private var _viewer:WingListView;
      
      private var container:Sprite;
      
      public function WingListMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new WingListView();
         _viewer.newAddEventListener("SELECT_WING",onSelectWing);
      }
      
      private function onSelectWing(param1:MoonEvent) : void
      {
         facade.sendNotification("SELECT_WING",param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WING_LIST","UPDATE_WING_LIST","CHANGE_ROLE_HEAD","SELECT_WING_INDEX","UPDATE_RED"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_WING_LIST":
               container.addChild(_viewer);
               _viewer.initWing();
               break;
            case "UPDATE_WING_LIST":
               _viewer.update(int(param1.getBody()));
               break;
            case "CHANGE_ROLE_HEAD":
               _viewer.onRLpageBar(null);
               _viewer.initWing();
               break;
            case "SELECT_WING_INDEX":
               _viewer.selectByIndex(int(param1.getBody()));
               break;
            case "UPDATE_RED":
               _viewer.onRLpageBar(null);
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.newRemoveEventListener("SELECT_WING",onSelectWing);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

