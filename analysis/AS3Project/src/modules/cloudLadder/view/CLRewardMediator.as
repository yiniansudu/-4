package modules.cloudLadder.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.cloudLadder.model.CloudLadderProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CLRewardMediator extends EventMediator
   {
      
      private var viewer:CLRewardView = new CLRewardView();
      
      private var proxy:CloudLadderProxy;
      
      public function CLRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("CloudLadderProxy") as CloudLadderProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         var _loc2_:int = int(param1.split("_")[1]);
         viewer.openShow(_loc2_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_REWARD","CLSTART"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "UPDATE_REWARD":
            case "CLSTART":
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

