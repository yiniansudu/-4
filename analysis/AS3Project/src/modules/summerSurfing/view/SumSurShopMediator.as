package modules.summerSurfing.view
{
   import flash.display.Sprite;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import modules.EventMediator;
   import modules.summerSurfing.model.SumSurProxy;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class SumSurShopMediator extends EventMediator
   {
      
      protected var viewer:SumSurShopView = new SumSurShopView();
      
      protected var proxy:SumSurProxy;
      
      public function SumSurShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("PetElfProxy") as SumSurProxy;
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
               container.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               buyCallBack(param1.getBody());
         }
      }
      
      public function buyCallBack(param1:Object) : void
      {
         if(param1.hasOwnProperty("beiKe"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().beiKe = param1.beiKe;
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

