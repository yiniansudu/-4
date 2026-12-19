package modules.zhouYinProp.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import modules.EventMediator;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ZhouYinShopMediator extends EventMediator
   {
      
      protected var viewer:ZhouYinShopView = new ZhouYinShopView();
      
      public function ZhouYinShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         viewer.newAddEventListener("BUY",onSendMessage);
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc2_:RequestProxy = new RequestProxy();
         _loc2_.buyShop(param1.data);
      }
      
      override protected function buttonHandler(param1:String) : void
      {
         if(param1 == "btn_close")
         {
            viewer.removeFromParent();
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_ZHOUYIN","UPDATE_REWARD"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "OPEN_ZHOUYIN":
               container.addChild(viewer);
               break;
            case "UPDATE_REWARD":
               if(viewer.parent)
               {
                  buyCallBack(param1.getBody());
               }
         }
      }
      
      public function buyCallBack(param1:Object) : void
      {
         if(viewer.parent)
         {
            if(param1.hasOwnProperty("weekBuyGoodsNum"))
            {
               UserModelManager.getIns().getCurretPlayerInfo().weekBuyGoodsNum = param1.weekBuyGoodsNum;
            }
            viewer.weekBuyGoods(param1.addItem.id);
            viewer.updateMoney();
         }
      }
   }
}

