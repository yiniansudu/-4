package modules.diZangZhiYuan.view
{
   import flash.display.Sprite;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.diZangZhiYuan.model.DZZYProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DZZYShopMediator extends EventMediator
   {
      
      protected var viewer:DZZYShopView = new DZZYShopView();
      
      protected var proxy:DZZYProxy;
      
      public function DZZYShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("DCZYProxy") as DZZYProxy;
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
         return ["OPEN_DZZY_SHOP","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_DZZY_SHOP":
               container.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               buyCallBack(param1.getBody());
         }
      }
      
      public function buyCallBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("xinYuanBi"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().xinYuanBi = param1.xinYuanBi;
         }
         if(param1.goodsNum > 0)
         {
            RecordNewManager.getIns().shopBuyNum[param1.goodsId] = param1.goodsNum;
         }
         viewer.weekBuyGoods(param1.addItem.id);
         viewer.updateMoney();
      }
   }
}

