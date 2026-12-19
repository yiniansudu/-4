package modules.horseCollect.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.horseCollect.model.HCollectProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HSelectPropMediator extends EventMediator
   {
      
      protected var viewer:HSelectPropView = new HSelectPropView();
      
      protected var proxy:HCollectProxy;
      
      public function HSelectPropMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("HorseElfProxy") as HCollectProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         facade.sendNotification("ADD_PROP",param1.data);
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_P_SEL_PROP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_P_SEL_PROP":
               container.addChild(viewer);
               viewer.update(Number(param1.getBody()));
         }
      }
   }
}

