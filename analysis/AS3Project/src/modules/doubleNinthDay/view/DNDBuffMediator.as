package modules.doubleNinthDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.doubleNinthDay.model.DNDProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DNDBuffMediator extends EventMediator
   {
      
      protected var viewer:DNDBuffView = new DNDBuffView();
      
      protected var proxy:DNDProxy;
      
      public function DNDBuffMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as DNDProxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_js")
         {
            proxy.useItem({
               "itemId":viewer.itemId,
               "pNum":1
            });
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_BUFF","CLOSE_VIEW","UPDATE_ITEM"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_BUFF":
               container.addChild(viewer);
               break;
            case "UPDATE_ITEM":
               viewer.update();
         }
      }
   }
}

