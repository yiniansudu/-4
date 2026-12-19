package modules.shop.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ShopVo;
   import modules.shop.model.ShopModelManager;
   import org.moon.event.MoonEvent;
   
   public class ShopBasicView extends ShopArenaView
   {
      
      protected var itemShops:Array = [];
      
      protected var px:int = 127;
      
      protected var py:int = 157;
      
      protected var gx:int = 3;
      
      protected var gy:int = 3;
      
      protected var moneyTxt2:TextField;
      
      public function ShopBasicView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         ShopModelManager.getIns().shopType = 22;
      }
      
      protected function createTextMoney() : void
      {
         moneyTxt = createText(671,121,16776960);
      }
      
      override protected function render() : void
      {
         mainPanel = getMovieClip("shop_panel");
         bg = new MovieClip();
         createTextMoney();
         updateMoney();
         super.render();
         if(Boolean(renderComplete))
         {
            this.renderComplete();
         }
      }
      
      override protected function addShopItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItem = null;
         var _loc1_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(number,0);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new ShopItem(this.moduleName);
            _loc2_.setData(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("BUY",onBuyProp);
            _loc2_.x = px + int(_loc3_ % 3) * (_loc2_.width + gx);
            _loc2_.y = py + int(_loc3_ / 3) * (_loc2_.height + gy);
            _loc2_.name = "item_" + (int(_loc3_ + 1));
            mainPanel.addChild(_loc2_);
            itemShops.push(_loc2_);
            _loc3_++;
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ShopItem = null;
         _loc4_ = 0;
         while(_loc4_ < itemShops.length)
         {
            _loc3_ = itemShops[_loc4_];
            _loc3_.visible = false;
            _loc4_++;
         }
         var _loc2_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(number,numPagebar.tabbarIndex);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = itemShops[_loc4_];
            _loc3_.visible = visible;
            _loc3_.setData(_loc2_[_loc4_]);
            _loc4_++;
         }
      }
      
      override public function weekBuyGoods(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItem = null;
         _loc3_ = 0;
         while(_loc3_ < itemShops.length)
         {
            _loc2_ = itemShops[_loc3_];
            if(_loc2_.vo && _loc2_.vo.itemId == param1)
            {
               _loc2_.checkShopLimit();
            }
            _loc3_++;
         }
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.text = "心愿币" + UserModelManager.getIns().getCurretPlayerInfo().xinYuanBi;
      }
   }
}

import flash.events.MouseEvent;
import models.managers.UserModelManager;
import models.vo.PlayerInfoVO;
import models.vo.module.ItemVoManager;
import models.vo.players.ItemVo;
import modules.shop.view.ShopItemBasic;
import modules.utils.CreateComponent;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;

class ShopItem extends ShopItemBasic
{
   
   public function ShopItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.initView();
   }
   
   override public function setData(param1:Object, param2:int = 0) : void
   {
      var _loc3_:String = null;
      super.setData(param1,param2);
      if(vo.xinYuanBi > 0)
      {
         priceTxt.text = "心愿币x" + vo.xinYuanBi;
      }
      else if(vo.beiKe > 0)
      {
         priceTxt.text = "贝壳币x" + vo.beiKe;
      }
      else if(vo.consumeSpirit > 0)
      {
         priceTxt.text = "灵魂x" + vo.consumeSpirit;
      }
      else if(vo.consumeYB > 0)
      {
         priceTxt.text = "点券x" + vo.consumeYB;
      }
      else
      {
         _loc3_ = ItemVoManager.getIns().getPropName(int(vo.changeID));
         priceTxt.text = _loc3_ + "x" + vo.purchaseNum;
      }
   }
   
   override protected function onClick(param1:MouseEvent) : void
   {
      var warnBar:WarnBar;
      var itemVo:ItemVo;
      var e:MouseEvent = param1;
      var num:int = int(mainPanel.txt_sl.text);
      var player:PlayerInfoVO = UserModelManager.getIns().getCurretPlayerInfo();
      if(vo.xinYuanBi > 0)
      {
         if(vo.xinYuanBi > player.xinYuanBi)
         {
            this.alert(0,"心愿币不足");
            return;
         }
      }
      else if(vo.beiKe > 0)
      {
         if(vo.beiKe > UserModelManager.getIns().getCurretPlayerInfo().beiKe)
         {
            CreateComponent.createAutoWarnBar("贝壳币不足");
            return;
         }
      }
      else if(vo.consumeSpirit > 0)
      {
         if(vo.beiKe > UserModelManager.getIns().getCurretPlayerInfo().spirit)
         {
            CreateComponent.createAutoWarnBar("灵魂不足");
            return;
         }
      }
      else
      {
         if(vo.consumeYB > 0)
         {
            if(vo.consumeYB > UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
            {
               CreateComponent.createAutoWarnBar("点券不足");
            }
            else
            {
               warnBar = CreateComponent.createWarnBar("你确定花费" + vo.consumeYB * num + "点券购买" + vo.name);
               warnBar.newAddEventListener("sure",(function():*
               {
                  var onSure:Function;
                  return onSure = function(param1:MoonEvent):void
                  {
                     data = {
                        "goodsId":vo.id,
                        "num":num
                     };
                     sendMessage(data);
                  };
               })());
            }
            return;
         }
         itemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(int(vo.changeID));
         if(itemVo == null || int(vo.purchaseNum) > itemVo.count)
         {
            CreateComponent.createAutoWarnBar("道具不足");
            return;
         }
      }
      data = {
         "goodsId":vo.id,
         "type":type,
         "num":num
      };
      sendMessage(data);
   }
   
   private function sendMessage(param1:Object) : void
   {
      this.newDispatchEvent("BUY",param1);
      mcNumberBar.reset();
   }
}
