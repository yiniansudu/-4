package modules.vip2.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.vip2.model.Vip2Proxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class Vip2ContentMediator extends EventMediator
   {
      
      protected var viewer:Vip2ContentView = new Vip2ContentView();
      
      public function Vip2ContentMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_get")
         {
            var proxy:Vip2Proxy = facade.retrieveProxy("Vip2Proxy") as Vip2Proxy;
            proxy.getReward(viewer.param);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_VIP2_CONTENT","UPDATE_VIP"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_VIP2_CONTENT":
               container.addChild(viewer);
               viewer.setData(param1.getBody());
               break;
            case "UPDATE_VIP":
               viewer.update();
         }
      }
   }
}

