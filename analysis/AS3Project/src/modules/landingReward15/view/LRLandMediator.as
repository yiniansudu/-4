package modules.landingReward15.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.landingReward15.model.LR15Proxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LRLandMediator extends EventMediator
   {
      
      private var viewer:LRLandView = new LRLandView();
      
      private var proxy:LR15Proxy;
      
      public function LRLandMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("LR15Proxy") as LR15Proxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.rewardOne(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_LAND","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_LAND":
               param1.getBody().addChild(viewer);
               break;
            case "UPDATE_REWARD":
               viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         viewer.dispose();
         viewer = null;
         container = null;
      }
   }
}

