package modules.horseCollect.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.vo.module.ItemVoManager;
   import modules.EventMediator;
   import modules.horseCollect.model.HCollectProxy;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class HShopMediator extends EventMediator
   {
      
      protected var viewer:HShopView = new HShopView();
      
      protected var param:Object;
      
      protected var proxy:HCollectProxy;
      
      public function HShopMediator(param1:String = null, param2:Object = null, param3:String = null)
      {
         container = param2 as Sprite;
         super(param1,viewer,param3);
         proxy = facade.retrieveProxy("HorseElfProxy") as HCollectProxy;
         viewer.newAddEventListener("event-up",onClick);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         var _loc5_:WarnBar = null;
         trace("itemId:" + param1.data.itemId,"count:" + param1.data.num);
         param = {
            "id":param1.data.itemId,
            "count":param1.data.num
         };
         var _loc3_:String = param1.data.name;
         var _loc2_:int = param1.data.price * param1.data.num;
         var _loc4_:Number = param1.data.consumeSpirit * param1.data.num;
         if(param1.data.num <= 0)
         {
            CreateComponent.createAutoWarnBar("购买数量不能小于1");
            return;
         }
         if(_loc2_ > 0)
         {
            if(_loc2_ <= UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
            {
               _loc5_ = CreateComponent.createWarnBar("你确定花费" + _loc2_ + "点券购买" + param1.data.num + "个" + _loc3_ + " ？");
               _loc5_.newAddEventListener("sure",onWarnBar);
            }
            else
            {
               CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(49));
            }
         }
         else if(_loc4_ <= UserModelManager.getIns().getCurretPlayerInfo().spirit)
         {
            _loc5_ = CreateComponent.createWarnBar("你确定花费" + _loc4_ + "灵魂购买" + param1.data.num + "个" + _loc3_ + " ？");
            _loc5_.newAddEventListener("sure",onWarnBar);
         }
         else
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(37));
         }
      }
      
      protected function onWarnBar(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = param1.currentTarget as WarnBar;
         var _loc2_:String = _loc3_.name;
         _loc3_.newRemoveEventListener("sure",onWarnBar);
         _loc3_.removeFromParent(true);
         _loc3_ = null;
         sendMessage([param]);
      }
      
      protected function sendMessage(param1:Array) : void
      {
         var _loc2_:Object = {"buyList":param1};
         proxy.buySpecialItem(_loc2_,buyCallBack);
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
         return ["OPEN_P_SHOP","CLOSE_VIEW"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         switch(param1.getName())
         {
            case "CLOSE_VIEW":
               viewer.removeFromParent();
               break;
            case "OPEN_P_SHOP":
               container.addChild(viewer);
         }
      }
   }
}

