package modules.dailyTask.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.dailyTask.model.DailyTaskProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DTRewardMediator extends EventMediator
   {
      
      private var viewer:DTRewardView = new DTRewardView();
      
      private var proxy:DailyTaskProxy;
      
      public function DTRewardMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("DailyTaskProxy") as DailyTaskProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         switch(param1)
         {
            case "btn_close":
               viewer.removeFromParent();
               break;
            case "btn_1":
               this.getReward(0);
               break;
            case "btn_2":
               this.getReward(1);
               break;
            case "btn_3":
               this.getReward(2);
         }
      }
      
      protected function getReward(param1:int) : void
      {
         proxy.getProgressReward({
            "id":viewer.id,
            "i":param1
         });
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_REWARD","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_REWARD":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_ITEM":
               viewer.removeFromParent();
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

