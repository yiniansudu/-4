package modules.treeDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.treeDay.model.TreeDayProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TreeDayGameMediator extends EventMediator
   {
      
      protected var viewer:TreeDayGameView = new TreeDayGameView();
      
      protected var proxy:TreeDayProxy;
      
      public function TreeDayGameMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as TreeDayProxy;
         viewer.newAddEventListener("change",onChange);
         viewer.newAddEventListener("complete",onEnd);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onChange(param1:MoonEvent) : void
      {
         proxy.playEffect(param1.data.name,param1.data.label,param1.data.pos);
      }
      
      protected function onEnd(param1:MoonEvent) : void
      {
         proxy.end(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_TD_GAME","GAME_OVER"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_TD_GAME":
               container.addChild(viewer);
               viewer.start(param1.getBody());
               break;
            case "GAME_OVER":
               viewer.showOver(param1.getBody());
         }
      }
   }
}

