package modules.neZhaNew.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NZOnlineMediator extends EventMediator
   {
      
      protected var viewer:NZOnlineView = new NZOnlineView();
      
      protected var proxy:NeZhaNewProxy;
      
      protected var isGetAll:Boolean;
      
      public function NZOnlineMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         viewer.newAddEventListener("event-click",onClick);
         proxy = facade.retrieveProxy("NeZhaNewProxy") as NeZhaNewProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_getAll")
         {
            isGetAll = true;
            this.getAllReward();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         isGetAll = false;
         proxy.getReward(param1.data);
      }
      
      protected function getAllReward() : void
      {
         if(isGetAll == true)
         {
            if(viewer.allRewardParam)
            {
               proxy.getReward(viewer.allRewardParam);
            }
            else
            {
               isGetAll = false;
            }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NZ_NZ_ONLINE","CLOSE_VIEW","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "NZ_NZ_ONLINE":
               container.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               if(viewer.parent)
               {
                  viewer.update();
                  this.getAllReward();
               }
         }
      }
   }
}

