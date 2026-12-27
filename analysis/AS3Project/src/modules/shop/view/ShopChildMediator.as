package modules.shop.view
{
   import controllers.SecondPassWordCmd;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import models.managers.RecordNewManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.proxys.RequestProxy;
   import models.vo.RequestVO;
   import models.vo.module.ShopVo;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.shop.model.ShopModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class ShopChildMediator extends Mediator
   {
      
      private var _viewer:ShopChildView;
      
      private var container:Sprite;
      
      protected var buyNum:int = 1;
      
      public function ShopChildMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
         _viewer = new ShopChildView();
         _viewer.getBtn("btn_close").addEventListener("click",onClick);
         _viewer.getBtn("btn_hs").addEventListener("click",onClick);
         _viewer.getBtn("btn_vipOpen").addEventListener("click",onClick);
         _viewer.getBtn("btn_vipReOpen").addEventListener("click",onClick);
         _viewer.newAddEventListener("BUY",onSendMessage);
         _viewer.newAddEventListener("BUY_NUM",onSendMessage);
         _viewer.newAddEventListener("OPEN",onSendMessage);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc2_:RequestVO = null;
         if(param1.currentTarget.name == "btn_close")
         {
            facade.sendNotification("CLOSE_SHOPMAIN");
         }
         else if(param1.currentTarget.name == "btn_hs")
         {
            _viewer.setData(2);
         }
         else
         {
            if(param1.currentTarget.name == "btn_vipOpen")
            {
               _loc2_ = new RequestVO("scene.vipHandler.vipOpenBlackMarket",{},backVipOpenBlack);
               facade.sendNotification("cmdRequestServer",_loc2_);
               return;
            }
            if(param1.currentTarget.name == "btn_vipReOpen")
            {
               _loc2_ = new RequestVO("scene.vipHandler.vipOpenBlackMarket",{"type":2},backVipOpenBlack);
               facade.sendNotification("cmdRequestServer",_loc2_);
               return;
            }
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:RequestVO = null;
         var _loc3_:Object = param1.data || {};
         buyNum = _loc3_.num || 1;
         var _loc2_:RequestProxy = new RequestProxy();
         if(param1.type == "BUY_NUM")
         {
            _loc2_.sendMessageSPW("scene.itemHandler.buySecretStallNum",backBuyNum,{});
            return;
         }
         if(param1.type == "OPEN")
         {
            _loc4_ = new RequestVO("scene.itemHandler.choiceBlackMarket",param1.data,backOpenCard);
            facade.sendNotification("cmdRequestServer",_loc4_);
            return;
         }
         switch(param1.data.type)
         {
            case 0:
               _loc4_ = new RequestVO("scene.itemHandler.generalShop",param1.data,backBuyGeneral);
               facade.sendNotification("cmdRequestServer",_loc4_);
               break;
            case 1:
               _loc4_ = new RequestVO("scene.itemHandler.secretShop",param1.data,backBuySecret);
               facade.sendNotification("cmdRequestServer",_loc4_);
               break;
            case 2:
               if(SecondPassWordCmd.doSecond("scene.itemHandler.blackMarket",param1.data,backBuyBlack))
               {
                  _loc4_ = new RequestVO("scene.itemHandler.blackMarket",param1.data,backBuyBlack);
                  facade.sendNotification("cmdRequestServer",_loc4_);
               }
         }
      }
      
      private function backOpenCard(param1:Object) : void
      {
         trace(param1);
         ShopModelManager.getIns().blackMarket = param1.blackMarket;
         if(param1.vipBlackMarketNum && param1.vipBlackMarketNum > 0)
         {
            VipModelManager.getIns().vipInfoVo.blackMarketNum = param1.vipBlackMarketNum;
         }
         _viewer.updateBackCard();
      }
      
      private function backBuyNum(param1:Object) : void
      {
         trace(param1);
         ShopModelManager.getIns().secretStallNum = param1.secretStallNum;
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         _viewer.updateSecretBuyNum();
         _viewer.updateMoney();
      }
      
      private function backBuyGeneral(param1:Object) : void
      {
         var _loc3_:UpdateVo = null;
         trace(param1);
         if(param1.goodsNum > 0)
         {
            RecordNewManager.getIns().shopBuyNum[param1.goodsId] = param1.goodsNum;
            _viewer.updateShopItems(param1.goodsId);
         }
         updateData(param1);
         var _loc2_:ShopVo = ShopModelManager.getIns().getShopVoById(param1.goodsId);
         if(_loc2_.consumeSpirit > 0)
         {
            CreateComponent.createAutoWarnBar("购买成功");
         }
         else
         {
            CreateComponent.createAutoWarnBar("兑换成功");
            _loc3_ = new UpdateVo();
            _loc3_.itemId = int(_loc2_.changeID);
            _loc3_.num = int(_loc2_.purchaseNum) * buyNum;
            _loc3_.type = 2;
            facade.sendNotification("CMD_UPDATE_BACKPACK",_loc3_);
         }
         facade.sendNotification("CMD_ADD_PROP");
      }
      
      private function backBuySecret(param1:Object) : void
      {
         trace(param1);
         if(param1.vipSecretStallNum > 0)
         {
            VipModelManager.getIns().vipInfoVo.secretStallNum = param1.vipSecretStallNum;
         }
         updateData(param1);
         CreateComponent.createAutoWarnBar("购买成功");
         ShopModelManager.getIns().secretStallNum = param1.secretStallNum;
         ShopModelManager.getIns().blackMarket = param1.blackMarket;
         ShopModelManager.getIns().shopItemData = param1.stallData;
         _viewer.updateSecretShop();
         var _loc5_:Object = param1.stallData;
         var _loc3_:Array = [];
         for each(var _loc4_:Object in _loc5_)
         {
            // Offline stallData also contains a numeric stallId metadata field.
            if(!(_loc4_ is Object) || !_loc4_.hasOwnProperty("stallId")) continue;
            _loc3_.push(int(_loc4_.stallId) - 1);
         }
         _loc3_.sort(16);
         var _loc2_:int = int(_loc3_[_loc3_.length - 1]);
         if(_loc3_.length == 2)
         {
            _viewer.playSecredNewSeatTX(_loc2_);
         }
      }
      
      private function backBuyBlack(param1:Object) : void
      {
         trace(param1);
         CreateComponent.createAutoWarnBar("购买成功");
         updateData(param1);
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         _viewer.updateMoney();
         ShopModelManager.getIns().blackMarket = param1.blackMarket;
         var _loc2_:int = 0;
         _viewer.closeBackCard(param1.stallId - 1);
         for each(var _loc3_:Object in param1.blackMarket.choiceInfo)
         {
            _loc2_++;
         }
         if(_loc2_ == 0)
         {
            _viewer.setData(101);
         }
         else
         {
            _viewer.updateBackCard();
         }
      }
      
      private function updateData(param1:Object) : void
      {
         if(param1.hasOwnProperty("vipBlackMarketNum"))
            VipModelManager.getIns().vipInfoVo.blackMarketNum = param1.vipBlackMarketNum;
         if(param1.addItem) updateBackPack(param1);
         else facade.sendNotification("CMD_GET_REWARD",param1);
         if(param1.hasOwnProperty("spirit"))
         {
            UserModelManager.getIns().getCurretPlayerInfo().spirit = param1.spirit;
         }
         _viewer.updateMoney();
      }
      
      private function updateBackPack(param1:Object) : void
      {
         var _loc3_:ItemVo = new ItemVo();
         _loc3_.buildFromObject(param1.addItem);
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemVo = _loc3_;
         _loc2_.type = 0;
         _loc2_.itemVo.isNew = true;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      private function backVipOpenBlack(param1:Object) : void
      {
         trace(param1);
         ShopModelManager.getIns().blackMarket = param1.blackMarket;
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         VipModelManager.getIns().vipInfoVo.blackMarketFreeResetCnt++;
         if(param1.hasOwnProperty("type"))
         {
            _viewer.resetOpenNum();
         }
         _viewer.updateMoney();
         _viewer.updateSecretShop();
         _viewer.setData(2);
      }
      
      override public function listNotificationInterests() : Array
      {
         return ["OPEN_SHOP_CHILD","GET_DATA"];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case "OPEN_SHOP_CHILD":
               container.addChild(_viewer);
               _viewer.setData(int(param1.getBody()));
               break;
            case "GET_DATA":
               _viewer.updateTabbar();
         }
      }
      
      override public function onRemove() : void
      {
         _viewer.getBtn("btn_close").removeEventListener("click",onClick);
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

