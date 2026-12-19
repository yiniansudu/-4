package modules.neZhaNew.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class NZTaskMediator extends EventMediator
   {
      
      protected var viewer:NZTaskView = new NZTaskView();
      
      protected var proxy:NeZhaNewProxy;
      
      public function NZTaskMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         viewer.newAddEventListener("event-click",onClick);
         proxy = facade.retrieveProxy("NeZhaNewProxy") as NeZhaNewProxy;
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.getReward(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["NZ_TASK_OPEN","CLOSE_VIEW","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "NZ_TASK_OPEN":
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

