package modules.panTao.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.panTao.model.PanTaoProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PanTaoShopMediator extends EventMediator
   {
      
      protected var viewer:PanTaoShopView = new PanTaoShopView();
      
      protected var proxy:PanTaoProxy;
      
      public function PanTaoShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PanTaoProxy") as PanTaoProxy;
         viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         viewer.removeFromParent();
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SUM_SHOP","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_SUM_SHOP":
               param1.getBody().addChild(viewer);
               break;
            case "UPDATE_REWARD":
               buyCallBack(param1.getBody());
         }
      }
      
      public function buyCallBack(param1:Object) : void
      {
         viewer.weekBuyGoods(param1.addItem.id);
         viewer.updateMoney();
      }
   }
}

