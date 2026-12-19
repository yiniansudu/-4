package modules.oldPlayer.view
{
   import flash.display.Sprite;
   import modules.EventMediator;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OPShopMediator extends EventMediator
   {
      
      protected var viewer:OPShopView;
      
      protected var proxy:OldPlayerProxy;
      
      public function OPShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         initShopView();
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("OldPlayerProxy") as OldPlayerProxy;
         viewer.newAddEventListener("event-up",onClick);
      }
      
      protected function initShopView() : void
      {
         viewer = new OPShopView();
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.buy(param1.data);
      }
      
      protected function buy(param1:*) : void
      {
         var param:Object;
         var name:String;
         var price:int;
         var spirit:Number;
         var data:* = param1;
         trace("itemId:" + data.itemId,"count:" + data.num);
         param = {
            "id":data.itemId,
            "count":data.num
         };
         name = data.name;
         price = data.price * data.num;
         spirit = data.consumeSpirit * data.num;
         if(data.num <= 0)
         {
            proxy.alert(0,"购买数量不能小于1");
            return;
         }
         if(price > 0)
         {
            if(price <= Unify.ticket)
            {
               proxy.againSure(0,"你确定花费" + price + "点券购买" + data.num + "个" + name + " ？").backFunction = function():void
               {
                  proxy.buySpecialItem({"buyList":[param]},buyCallBack);
               };
            }
            else
            {
               proxy.alert(49);
            }
         }
      }
      
      private function buyCallBack(param1:*) : void
      {
         Unify.updateLimit(param1);
         proxy.updateSaveData({"items":param1.itemList});
         viewer.update();
         facade.sendNotification("UPDATE_MONEY");
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_SHOP":
               container.addChild(viewer);
         }
      }
   }
}

