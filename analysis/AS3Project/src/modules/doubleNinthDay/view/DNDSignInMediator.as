package modules.doubleNinthDay.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.doubleNinthDay.model.DNDProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DNDSignInMediator extends EventMediator
   {
      
      protected var viewer:DNDSignInView = new DNDSignInView();
      
      protected var proxy:DNDProxy;
      
      public function DNDSignInMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as DNDProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.signIn(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SIGNIN","UPDATE_SIGNIN","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SIGNIN":
               container.addChild(viewer);
               if(!viewer.hasSignInData)
               {
                  proxy.getSignInInfo({});
               }
               break;
            case "UPDATE_SIGNIN":
               viewer.updateData(param1.getBody());
         }
      }
   }
}

