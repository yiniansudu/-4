package modules.oldPlayer.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldPlayer.model.OldPlayerProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPRewardMediator extends EventMediator
   {
      
      protected var viewer:OPRewardView = new OPRewardView();
      
      protected var proxy:OldPlayerProxy;
      
      public function OPRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("OldPlayerProxy") as OldPlayerProxy;
         viewer.newAddEventListener("event-click",onClick);
         viewer.newAddEventListener("complete",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         if(param1.type == "event-click")
         {
            proxy.getTaskReward(param1.data);
         }
         else
         {
            proxy.getScoreReward(param1.data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD","CLOSE_VIEW","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_REWARD":
               container.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
   }
}

