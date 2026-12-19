package modules.walkNumber.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.walkNumber.model.WalkNumberProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class WNMapMediator extends EventMediator
   {
      
      protected var viewer:WNMapView = new WNMapView();
      
      protected var proxy:WalkNumberProxy;
      
      public function WNMapMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("WalkNumberProxy") as WalkNumberProxy;
         viewer.newAddEventListener("showReward",onShowReward);
      }
      
      private function onShowReward(param1:MoonEvent) : void
      {
         proxy.showReward(param1.data);
         facade.sendNotification("SHOW_REWARD");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_WN_MAP","UPDATE_WALK_DATA","START_GO"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "OPEN_WN_MAP":
               param1.getBody().addChild(viewer);
               break;
            case "UPDATE_WALK_DATA":
               viewer.updateMap();
               break;
            case "START_GO":
               viewer.startGo(_loc2_);
         }
      }
   }
}

