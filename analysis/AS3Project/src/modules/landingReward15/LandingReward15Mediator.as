package modules.landingReward15
{
   import modules.BasicMediator;
   import modules.landingReward15.model.LR15Proxy;
   import modules.landingReward15.view.LR15ExaltMediator;
   import modules.landingReward15.view.LRLandMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class LandingReward15Mediator extends BasicMediator
   {
      
      private var devLocal_viewer:LandingReward15Module;
      
      private var proxy:LR15Proxy;
      
      public function LandingReward15Mediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as LandingReward15Module;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
      }
      
      override protected function initStartupCommand() : void
      {
         facade.registerProxy(new LR15Proxy());
         facade.registerMediator(new LR15ExaltMediator("MED_EXALT",viewComponent,moduleName));
         facade.registerMediator(new LRLandMediator("MED_LAND",viewComponent,moduleName));
         proxy = facade.retrieveProxy("LR15Proxy") as LR15Proxy;
      }
      
      override protected function renderComplete() : void
      {
         super.renderComplete();
         facade.sendNotification("OPEN_LAND",devLocal_viewer.getMc("container"));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         super.buttonHandler(param1);
         if(param1 == "btnGetReward")
         {
            proxy.rewardMore({});
         }
         else if(param1 == "btnBuyWelfare")
         {
            facade.sendNotification("OPEN_EXALT");
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("UPDATE_REWARD" === _loc2_)
         {
            devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         updateToolRight();
         facade.removeProxy("LR15Proxy");
         facade.removeMediator("MED_EXALT");
         facade.removeMediator("MED_LAND");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

