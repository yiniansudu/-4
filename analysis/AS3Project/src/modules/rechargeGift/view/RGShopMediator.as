package modules.rechargeGift.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.rechargeGift.model.RechargeGiftProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RGShopMediator extends EventMediator
   {
      
      protected var viewer:RGShopView = new RGShopView();
      
      protected var proxy:RechargeGiftProxy;
      
      public function RGShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("RechargeGiftProxy") as RechargeGiftProxy;
         viewer.newAddEventListener("event-click",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         proxy.buyShop(param1.data);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_RG_SHOP","UPDATE_REWARD","CLOSE_VIEW","UPDATE_RECHARGE_ACTIVITY"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_RG_SHOP":
               container.addChild(viewer);
               viewer.update();
               break;
            case "UPDATE_REWARD":
            case "UPDATE_RECHARGE_ACTIVITY":
               if(viewer.parent)
               {
                  viewer.update();
               }
         }
      }
   }
}

