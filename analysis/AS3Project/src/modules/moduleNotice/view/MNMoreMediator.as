package modules.moduleNotice.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.moduleNotice.model.MNProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MNMoreMediator extends EventMediator
   {
      
      private var viewer:MNMoreView = new MNMoreView();
      
      private var proxy:MNProxy;
      
      public function MNMoreMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         container = param2 as Sprite;
         proxy = facade.retrieveProxy("MNProxy") as MNProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.commit(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_MN_MORE","UPDATE_MORE"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_MN_MORE":
               container.addChild(viewer);
               viewer.goToReward();
               break;
            case "UPDATE_MORE":
               if(viewer.parent)
               {
                  viewer.update();
               }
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

