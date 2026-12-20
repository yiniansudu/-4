package modules.mall.view
{
   import flash.display.Sprite;
   import models.managers.UserModelManager;
   import models.proxys.RequestProxy;
   import models.vo.module.ItemVoManager;
   import models.vo.players.ItemVo;
   import models.vo.players.UpdateVo;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class MallBasicMediator extends Mediator
   {
      
      protected var _viewer:MallBasicView;
      
      protected var container:Sprite;
      
      protected var param:Object;
      
      protected var isLimit:Boolean;
      
      protected var buyItem:BuyItem;
      
      public function MallBasicMediator(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         container = param2 as Sprite;
      }
      
      protected function initBuyItemEvent() : void
      {
         for each(var _loc1_:BuyItem in _viewer.getBuyItems())
         {
            _loc1_.newAddEventListener("event-up",onSendMessage);
            _loc1_.newAddEventListener("event-click",onClick);
         }
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
      }
      
      protected function onSendMessage(param1:MoonEvent) : void
      {
         var _loc4_:WarnBar = null;
         trace("itemId:" + param1.data.itemId,"count:" + param1.data.num);
         buyItem = param1.currentTarget as BuyItem;
         param = {
            "id":param1.data.itemId,
            "count":param1.data.num
         };
         isLimit = param1.data.isLimit;
         var _loc3_:String = param1.data.name;
         var _loc2_:int = param1.data.price * param1.data.num;
         if(param1.data.num <= 0)
         {
            CreateComponent.createAutoWarnBar("购买数量不能小于1");
            return;
         }
         if(_loc2_ <= UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
         {
            _loc4_ = CreateComponent.createWarnBar("你确定花费" + _loc2_ + "点券购买" + param1.data.num + "个" + _loc3_ + " ？",-1,true);
            _loc4_.newAddEventListener("sure",onWarnBar);
         }
         else
         {
            CreateComponent.createAutoWarnBar(ItemVoManager.getIns().getTipsContentById(49));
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
         var _loc2_:RequestProxy = new RequestProxy();
         if(isLimit)
         {
            _loc2_.buySpecialItem({"buyList":param1},backFunction);
         }
         else
         {
            _loc2_.buyMall({"buyList":param1},backFunction);
         }
      }
      
      protected function backFunction(param1:Object) : void
      {
         var _loc2_:int = 0;
         trace(param1);
         if(buyItem && buyItem.mallVo)
         {
            if(!buyItem.mallVo.offlineGiftSale && buyItem.mallVo.purchaseMaxNum > 0)
            {
               Unify.updateLimit(param1);
               buyItem.updateLimit();
            }
         }
         CreateComponent.createAutoWarnBar("购买成功");
         UserModelManager.getIns().getCurretPlayerInfo().pointTicket = param1.gem;
         facade.sendNotification("UPDATE_POINT_TICKET");
         if(param1.itemList)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.itemList.length)
            {
               updateBackpack(param1.itemList[_loc2_]);
               _loc2_++;
            }
         }
         if(param1.equipList)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.equipList.length)
            {
               updateBackpack(param1.equipList[_loc2_]);
               _loc2_++;
            }
         }
         if(param1.fashionList)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.fashionList.length)
            {
               updateBackpack(param1.fashionList[_loc2_]);
               _loc2_++;
            }
         }
         if(param1.featherList)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.featherList.length)
            {
               updateBackpack(param1.featherList[_loc2_]);
               _loc2_++;
            }
         }
         facade.sendNotification("CMD_ADD_PROP");
      }
      
      private function updateBackpack(param1:Object) : void
      {
         var _loc2_:UpdateVo = new UpdateVo();
         _loc2_.itemVo = new ItemVo();
         _loc2_.itemVo.buildFromObject(param1);
         _loc2_.type = 0;
         _loc2_.itemVo.isNew = true;
         facade.sendNotification("CMD_UPDATE_BACKPACK",_loc2_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = param1.getName();
         if("CLOSE_VIEW" === _loc2_)
         {
            if(_viewer.parent)
            {
               container.removeChild(_viewer);
            }
         }
      }
      
      override public function onRemove() : void
      {
         for each(var _loc1_:BuyItem in _viewer.getBuyItems())
         {
            _loc1_.newRemoveEventListener("event-up",onSendMessage);
            _loc1_.newRemoveEventListener("event-click",onClick);
         }
         _viewer.dispose();
         _viewer = null;
         container = null;
      }
   }
}

