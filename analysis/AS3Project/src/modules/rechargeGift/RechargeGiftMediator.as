package modules.rechargeGift
{
   import models.managers.UserModelManager;
   import modules.BasicMediator;
   import modules.rechargeGift.model.RechargeGiftProxy;
   import modules.rechargeGift.view.RGGifgMediator;
   import modules.rechargeGift.view.RGShopMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class RechargeGiftMediator extends BasicMediator
   {
      
      private var devLocal_viewer:RechargeGiftModule;
      
      private var proxy:RechargeGiftProxy;
      
      private var param:Object;
      
      public function RechargeGiftMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         devLocal_viewer = param2 as RechargeGiftModule;
         devLocal_viewer.newAddEventListener("change",onSendMessage);
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         facade.sendNotification("CLOSE_VIEW");
         if(param1.data == 0)
         {
            facade.sendNotification("OPEN_RG_GIFT");
         }
         else
         {
            facade.sendNotification("OPEN_RG_SHOP");
         }
      }
      
      override protected function initStartupCommand() : void
      {
         proxy = new RechargeGiftProxy();
         facade.registerProxy(proxy);
         facade.registerMediator(new RGGifgMediator("RG_GIFT_MEDIATOR",viewComponent,moduleName));
         facade.registerMediator(new RGShopMediator("RG_SHOP_MEDIATOR",viewComponent,moduleName));
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            facade.sendNotification("CLOSE_VIEW");
            removeMySelf();
         }
      }
      
      override protected function createNameList() : void
      {
         super.createNameList();
         nameList.push("UPDATE_REWARD");
         nameList.push("UPDATE_RECHARGE_ACTIVITY");
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case "UPDATE_REWARD":
               if(_loc2_.hasOwnProperty("baoQuan"))
               {
                  UserModelManager.getIns().getCurretPlayerInfo().baoQuan = _loc2_.baoQuan;
               }
               devLocal_viewer.update();
               break;
            case "UPDATE_RECHARGE_ACTIVITY":
               devLocal_viewer.update();
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy("RechargeGiftProxy");
         facade.removeMediator("RG_GIFT_MEDIATOR");
         facade.removeMediator("RG_SHOP_MEDIATOR");
         devLocal_viewer.destroy();
         super.onRemove();
      }
   }
}

