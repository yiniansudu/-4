package modules.double11.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.double11.model.Double11Proxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DB11BuyMediator extends EventMediator
   {
      
      private var viewer:DB11BuyView = new DB11BuyView();
      
      private var devLocal_container:Sprite;
      
      private var proxy:Double11Proxy;
      
      public function DB11BuyMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         super(param1,viewer,param3);
         devLocal_container = param2 as Sprite;
         proxy = facade.retrieveProxy("Double11Proxy") as Double11Proxy;
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_buy")
         {
            proxy.buy({});
         }
         viewer.removeFromParent();
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_DB11_BUY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("OPEN_DB11_BUY" === _loc2_)
         {
            devLocal_container.addChild(viewer);
         }
      }
      
      override public function onRemove() : void
      {
         viewer.removeFromParent(true);
         viewer = null;
         devLocal_container = null;
      }
   }
}

