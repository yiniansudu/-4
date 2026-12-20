package modules.mall.view
{
   import controllers.SecondPassWordCmd;
   import flash.events.MouseEvent;
   import models.constants.Const;
   import models.managers.UserModelManager;
   import models.vo.RequestVO;
   import models.vo.module.ItemVoManager;
   import modules.utils.CreateComponent;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MallGiftBagMediator extends MallBasicMediator
   {
      
      public function MallGiftBagMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         _viewer = new MallGiftBagView();
         initBuyItemEvent();
         _viewer.getBtn("btn_close").addEventListener("click",onClose);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["CLOSE_VIEW","OPEN_MALL_GIFT_BAG"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         super.handleNotification(param1);
         var _loc2_:String = param1.getName();
         if("OPEN_MALL_GIFT_BAG" === _loc2_)
         {
            container.addChild(_viewer);
         }
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification(Const.CLOSE_MODULE);
         }
      }
      
      override protected function onSendMessage(param1:MoonEvent) : void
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
      
      override protected function sendMessage(param1:Array) : void
      {
         var _loc3_:RequestVO = null;
         var _loc2_:Object = {"buyList":param1};
         if(SecondPassWordCmd.doSecond("scene.mallHandler.buySpecialItem",_loc2_,backFunction))
         {
            _loc3_ = new RequestVO("scene.mallHandler.buySpecialItem",_loc2_,backFunction);
            facade.sendNotification("cmdRequestServer",_loc3_);
         }
      }
      
      override protected function backFunction(param1:Object) : void
      {
         super.backFunction(param1);
         var gift:Object = param ? MallModelManager.getIns().getMallVoById(param.id) : null;
         if(gift && gift.offlineGiftSale)
         {
            if(param1.hasOwnProperty("spirit"))
            {
               UserModelManager.getIns().getCurretPlayerInfo().spirit = param1.spirit;
            }
         }
         else
         {
            Unify.updateLimit(param1);
         }
         _viewer.update();
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClose);
         super.onRemove();
      }
   }
}

