package modules.shop.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.ItemVoManager;
   import models.vo.module.ShopItemVo;
   import models.vo.module.ShopVo;
   import modules.basic.BasicHelp;
   import modules.basic.BasicView;
   import modules.shop.model.ShopModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class ShopChildView extends BasicView
   {
      
      public static var openNum:int;
      
      private var tabbar:McTabBar;
      
      private var shopItemVos:Vector.<ShopItem> = new Vector.<ShopItem>();
      
      private const COMMON_NUM:int = 9;
      
      private const STALL_NUM:int = 5;
      
      private var number:int;
      
      private var pointTicket:TextField;
      
      private var openText:TextField;
      
      private var spirit:TextField;
      
      private var buyNum:TextField;
      
      private var btnAdd:McButton;
      
      private var btnHs:SimpleButton;
      
      private var btnGoBlack:McButton;
      
      private var data:Object;
      
      private var numPagebar:McTabBar;
      
      private var hellTab:MovieClip;
      
      private var help:BasicHelp;
      
      public function ShopChildView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         mainPanel = getMovieClip("shop_panel");
         this.addChild(mainPanel);
         btnHs = mainPanel["btn_hs"];
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"],mainPanel);
         pointTicket = createText(545,127,16776960);
         spirit = createText(709,127,16777215);
         buyNum = createText(137,170,16759296);
         openText = createText(645,170,16759296);
         updateMoney();
         btnAdd = new McButton();
         btnAdd.buttonmc = mainPanel["btn_Add"];
         btnAdd.isButtonModel = true;
         btnAdd.addEvent();
         btnAdd.newAddEventListener("event-up",onBuyNum);
         isShopBtnVipOpen(false);
         isShopBtnReVipOpen(false);
         mainPanel["btn_vipReOpen"].x = mainPanel["btn_vipOpen"].x;
         help = new BasicHelp(mainPanel);
         help.setHelpTipId(277);
         help.visible = false;
      }
      
      private function isShopBtnVipOpen(param1:Boolean) : void
      {
         mainPanel["btn_vipOpen"].visible = param1;
         trace(VipModelManager.getIns().vipVo.openBlackMarketNum,VipModelManager.getIns().vipInfoVo.blackMarketFreeResetCnt);
         var _loc2_:Number = goBlackShopNum;
         if(_loc2_ <= 0)
         {
            mainPanel["btn_vipOpen"].visible = false;
         }
      }
      
      private function isShopBtnReVipOpen(param1:Boolean) : void
      {
         mainPanel["btn_vipReOpen"].visible = param1;
         var _loc2_:Number = goBlackShopNum;
         if(_loc2_ <= 0)
         {
            mainPanel["btn_vipReOpen"].visible = false;
         }
         if(mainPanel["btn_vipReOpen"].visible)
         {
            this.addCover(1);
         }
      }
      
      public function updateTabbar() : void
      {
         if(ShopModelManager.getIns().blackMarket.open == 0)
         {
            mainPanel["btn_3"].visible = false;
            isShopBtnVipOpen(true);
         }
      }
      
      private function onBuyNum(param1:MoonEvent) : void
      {
         var _loc2_:String = "你确定要花费" + CommonConfig.shenmiShopPointTicket + "点券增加" + CommonConfig.shenmiShopBuyNum + "次购买次数?";
         var _loc3_:WarnBar = CreateComponent.createWarnBar(_loc2_);
         _loc3_.newAddEventListener("sure",onWarnBar);
      }
      
      private function onWarnBar(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = param1.currentTarget as WarnBar;
         _loc2_.newRemoveEventListener("sure",onWarnBar);
         _loc2_ = null;
         this.newDispatchEvent("BUY_NUM");
      }
      
      public function updateMoney() : void
      {
         pointTicket.text = UserModelManager.getIns().getCurretPlayerInfo().pointTicket.toString();
         spirit.text = UserModelManager.getIns().getCurretPlayerInfo().spirit.toString();
      }
      
      private function createText(param1:int, param2:int, param3:uint) : TextField
      {
         var _loc4_:TextField = CreateComponent.createTextField(param1,param2,250,25,"left",18,param3);
         mainPanel.addChild(_loc4_);
         return _loc4_;
      }
      
      public function setData(param1:int) : void
      {
         if(1 == param1)
         {
            tabbar.tabbarIndex = 0;
            mainPanel["btn_1"].visible = mainPanel["btn_2"].visible = mainPanel["btn_3"].visible = false;
            hellTab = getMovieClip("btn_dhcl");
            this.addChild(hellTab);
            hellTab.x = mainPanel["btn_1"].x;
            hellTab.y = mainPanel["btn_1"].y;
            hellTab.gotoAndStop(3);
            createNumPageBar();
         }
         else
         {
            if(hellTab)
            {
               this.removeChild(hellTab);
               hellTab = null;
            }
            if(param1 == 101)
            {
               tabbar.tabbarIndex = 1;
            }
            else
            {
               tabbar.tabbarIndex = param1;
            }
         }
      }
      
      public function updateSecretShop() : void
      {
         removeShopItems();
         addShopItemStall();
         updateSecretBuyNum();
         var _loc1_:Object = ShopModelManager.getIns().blackMarket;
         var _loc2_:Boolean = _loc1_.open == 1;
         if(_loc2_)
         {
            btnHs.visible = true;
            mainPanel["btn_3"].visible = true;
            isShopBtnVipOpen(false);
         }
         else
         {
            btnHs.visible = false;
            mainPanel["btn_3"].visible = false;
            isShopBtnVipOpen(true);
         }
         help.visible = _loc2_;
      }
      
      public function playSecredNewSeatTX(param1:int) : void
      {
         var _loc2_:ShopItem = shopItemVos[param1];
         _loc2_.playSecredTX();
      }
      
      public function updateSecretBuyNum() : void
      {
         var _loc1_:int = ShopModelManager.getIns().secretStallNum;
         _loc1_ += VipModelManager.getIns().vipVo.stallNum - VipModelManager.getIns().vipInfoVo.secretStallNum;
         buyNum.text = "今日剩余购买次数 " + _loc1_;
         _loc1_ = goBlackShopNum;
         _loc1_ = _loc1_ <= 0 ? 0 : _loc1_;
         openText.text = "今日免费开黑市" + _loc1_ + "次";
      }
      
      private function get goBlackShopNum() : int
      {
         return int(VipModelManager.getIns().vipVo.openBlackMarketNum - VipModelManager.getIns().vipInfoVo.blackMarketFreeResetCnt);
      }
      
      public function updateOpenNum() : void
      {
         buyNum.text = "当前可翻牌次数 " + openNum;
         if(openNum == 0)
         {
            isShopBtnReVipOpen(true);
         }
      }
      
      public function closeBackCard(param1:int) : void
      {
         shopItemVos[param1].close();
      }
      
      public function updateBackCard() : void
      {
         var _loc1_:ShopItem = null;
         var _loc4_:ShopItemVo = null;
         var _loc3_:Object = ShopModelManager.getIns().blackMarket;
         for each(var _loc2_:Object in _loc3_.choiceInfo)
         {
            _loc1_ = shopItemVos[int(_loc2_.choiceIndex) - 1];
            _loc4_ = ShopModelManager.getIns().getShopItemVoById(int(_loc2_.goodsId));
            _loc1_.setData(_loc4_,2);
            ShopItemStall(_loc1_).startAction();
         }
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         removeShopItems();
         Unify.textClear(buyNum);
         btnHs.visible = false;
         if(tabbar.tabbarIndex == 1)
         {
            btnAdd.buttonmc.visible = true;
            isShopBtnVipOpen(true);
         }
         else
         {
            btnAdd.buttonmc.visible = false;
            isShopBtnVipOpen(false);
         }
         if(tabbar.tabbarIndex == 0)
         {
            buyNum.visible = false;
            openText.visible = false;
         }
         else
         {
            buyNum.visible = true;
            openText.visible = true;
         }
         removeNumPageBar();
         isShopBtnReVipOpen(false);
         switch(tabbar.tabbarIndex)
         {
            case 0:
               number = 9;
               addShopItem();
               createNumPageBar();
               break;
            case 1:
               number = 5;
               updateSecretShop();
               break;
            case 2:
               number = 5;
               addShopItemBlack();
               updateOpenNum();
         }
      }
      
      private function removeShopItems() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < shopItemVos.length)
         {
            _loc1_ = shopItemVos[_loc2_];
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         shopItemVos.length = 0;
      }
      
      private function addShopItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItem = null;
         var _loc1_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(number,0);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new ShopItem();
            _loc2_.setData(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("BUY",onBuyProp);
            _loc2_.x = 120 + int(_loc3_ % 3) * (_loc2_.width + 3);
            _loc2_.y = 164 + int(_loc3_ / 3) * (_loc2_.height + 3);
            _loc2_.name = "item_" + (int(_loc3_ + 1));
            mainPanel.addChild(_loc2_);
            shopItemVos.push(_loc2_);
            _loc3_++;
         }
      }
      
      private function removeNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
      }
      
      private function createNumPageBar() : void
      {
         removeNumPageBar();
         var _loc1_:int = Math.ceil(ShopModelManager.getIns().newShopVos.length / 9);
         numPagebar = getNumMcTabBar(480,518,_loc1_);
         numPagebar.tabbarIndex = 0;
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:ShopItem = null;
         _loc4_ = 0;
         while(_loc4_ < shopItemVos.length)
         {
            _loc3_ = shopItemVos[_loc4_];
            _loc3_.visible = false;
            _loc4_++;
         }
         var _loc2_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(number,numPagebar.tabbarIndex);
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = shopItemVos[_loc4_];
            _loc3_.visible = visible;
            _loc3_.setData(_loc2_[_loc4_]);
            _loc4_++;
         }
      }
      
      private function addShopItemStall() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ShopItem = null;
         _loc3_ = 0;
         while(_loc3_ < number)
         {
            _loc1_ = new ShopItemStall();
            _loc1_.x = 188 + _loc3_ * (_loc1_.width + 2);
            _loc1_.y = 200;
            _loc1_.name = "item_" + (int(_loc3_ + 1));
            _loc1_.setData(null,1);
            _loc1_.newAddEventListener("BUY",onBuyProp);
            mainPanel.addChild(_loc1_);
            shopItemVos.push(_loc1_);
            _loc3_++;
         }
         for each(var _loc2_:Object in ShopModelManager.getIns().shopItemData)
         {
            // Offline stallData also contains a numeric stallId metadata field.
            if(!(_loc2_ is Object) || !_loc2_.hasOwnProperty("stallId")) continue;
            _loc1_ = shopItemVos[int(_loc2_.stallId) - 1];
            _loc1_.setData(ShopModelManager.getIns().getShopItemVoById(int(_loc2_.goodsId)),1);
         }
      }
      
      private function addShopItemBlack() : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:ShopItemStall = null;
         var _loc3_:int = 0;
         var _loc6_:Object = ShopModelManager.getIns().blackMarket;
         _loc7_ = 0;
         while(_loc7_ < number)
         {
            _loc2_ = _loc7_ + 1;
            _loc4_ = new ShopItemStall();
            _loc4_.x = 188 + _loc7_ * (_loc4_.width + 2);
            _loc4_.y = 200;
            _loc4_.name = "item_" + _loc2_;
            _loc4_.setData(null,2);
            this.addChild(_loc4_);
            _loc4_.newAddEventListener("OPEN",onOpenCard);
            _loc4_.newAddEventListener("BUY",onBuyProp);
            shopItemVos.push(_loc4_);
            for each(var _loc5_:Object in _loc6_.choiceInfo)
            {
               if(_loc2_ == _loc5_.choiceIndex)
               {
                  _loc4_.setData(ShopModelManager.getIns().getShopItemVoById(int(_loc5_.goodsId)),2);
                  _loc4_.open();
                  _loc3_++;
               }
            }
            _loc7_++;
         }
         var _loc1_:int = CommonConfig.blackMarketNum + VipModelManager.getIns().vipVo.blackMarketNum;
         openNum = _loc1_ - _loc3_ - VipModelManager.getIns().vipInfoVo.blackMarketNum;
         if(openNum <= 0)
         {
            openNum = 0;
            removeBackEvent();
         }
      }
      
      public function resetOpenNum() : void
      {
         VipModelManager.getIns().vipInfoVo.blackMarketNum = 0;
      }
      
      private function onBuyProp(param1:MoonEvent) : void
      {
         var _loc3_:WarnBar = null;
         var _loc2_:Object = ShopModelManager.getIns().blackMarket;
         if(param1.data.type == 1 && _loc2_.open == 1)
         {
            _loc3_ = CreateComponent.createWarnBar(ItemVoManager.getIns().getTipsContentById(55));
            btnGoBlack = new McButton();
            btnGoBlack.buttonmc = getMovieClip("btn_qhskk");
            btnGoBlack.addEvent();
            btnGoBlack.isButtonModel = true;
            _loc3_.getButtonCancel().buttonmc.visible = false;
            _loc3_.addChild(btnGoBlack.buttonmc);
            btnGoBlack.buttonmc.x = _loc3_.getButtonCancel().x - 20;
            btnGoBlack.buttonmc.y = _loc3_.getButtonCancel().y;
            btnGoBlack.newAddEventListener("event-up",onWarnBarGo);
            _loc3_.newAddEventListener("sure",onWarnBarGo);
            data = param1.data;
         }
         else
         {
            data = param1.data;
            sendMessageBuyProp();
         }
      }
      
      private function sendMessageBuyProp() : void
      {
         this.newDispatchEvent("BUY",data);
      }
      
      private function onWarnBarGo(param1:MoonEvent) : void
      {
         var _loc2_:WarnBar = null;
         if(param1.currentTarget == btnGoBlack)
         {
            setData(2);
            _loc2_ = btnGoBlack.buttonmc.parent as WarnBar;
            _loc2_.removeFromParent(true);
            _loc2_ = null;
         }
         else
         {
            _loc2_ = param1.currentTarget as WarnBar;
            _loc2_.newRemoveEventListener("sure",onWarnBarGo);
            _loc2_ = null;
            sendMessageBuyProp();
         }
         btnGoBlack.removeEvent();
         btnGoBlack.newRemoveEventListener("event-up",onWarnBarGo);
         btnGoBlack.dispose();
      }
      
      private function removeBackEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < number)
         {
            _loc1_ = shopItemVos[_loc2_];
            _loc1_.newRemoveEventListener("OPEN",onOpenCard);
            _loc1_.removeBackEvent();
            _loc2_++;
         }
      }
      
      private function onOpenCard(param1:MoonEvent) : void
      {
         openNum = openNum - 1;
         if(openNum <= 0)
         {
            removeBackEvent();
         }
         var _loc2_:int = int(param1.currentTarget.name.split("_")[1]);
         this.newDispatchEvent("OPEN",{"choiceIndex":_loc2_});
         updateOpenNum();
      }
      
      public function updateShopItems(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItem = null;
         _loc3_ = 0;
         while(_loc3_ < shopItemVos.length)
         {
            _loc2_ = shopItemVos[_loc3_];
            if(_loc2_.vo && _loc2_.vo.id == param1)
            {
               _loc2_.checkShopLimit();
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         removeShopItems();
         tabbar.dispose();
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.Sprite;
import flash.events.Event;
import flash.events.MouseEvent;
import flash.geom.PerspectiveProjection;
import flash.geom.Point;
import models.managers.UserModelManager;
import models.managers.VipModelManager;
import models.vo.module.ShopItemVo;
import modules.shop.model.ShopModelManager;
import modules.shop.view.ShopItemBasic;
import modules.utils.CreateComponent;
import modules.utils.prop.Prop;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ShopItem extends ShopItemBasic
{
   
   public function ShopItem()
   {
      super();
   }
}

class ShopItemStall extends ShopItem
{
   
   private var devLocal_vo:ShopItemVo;
   
   private var backImage:MovieClip;
   
   private var tx:MovieClip;
   
   public function ShopItemStall()
   {
      super();
   }
   
   public function ShopItem() : void
   {
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "shop";
      updateMainPanel();
   }
   
   override public function setData(param1:Object, param2:int = 0) : void
   {
      var _loc3_:PerspectiveProjection = null;
      devLocal_vo = ShopItemVo(param1);
      this.type = param2;
      updateProp();
      this.type = param2;
      if(param2 == 1)
      {
         if(devLocal_vo == null)
         {
            backImage = getMovieClip("BuyItemBack");
            backImage.stop();
            this.addChild(backImage);
         }
         else if(backImage)
         {
            this.removeChild(backImage);
         }
      }
      else if(param2 == 2)
      {
         if(devLocal_vo == null)
         {
            mainPanel.visible = false;
            mainPanel.rotationY = 180;
            backMc = new McButton();
            backMc.buttonmc = getMovieClip("BuyItemBack");
            this.addChild(backMc.buttonmc);
            backMc.addEvent();
            backMc.isButtonModel = true;
            backMc.newAddEventListener("event-up",onMouseUp);
            _loc3_ = new PerspectiveProjection();
            _loc3_.projectionCenter = new Point(mainPanel.x,mainPanel.y);
            mainPanel.transform.perspectiveProjection = _loc3_;
            backMc.buttonmc.transform.perspectiveProjection = _loc3_;
         }
      }
   }
   
   public function open() : void
   {
      if(backMc)
      {
         removeBackEvent();
         backMc.buttonmc.visible = false;
      }
      isOpen = true;
      updateMainPanel();
   }
   
   override public function close() : void
   {
      var _loc1_:MovieClip = getMovieClip("BuyItemBack");
      _loc1_.stop();
      this.addChild(_loc1_);
      playSecredTX();
   }
   
   public function startAction() : void
   {
      var self:Sprite;
      if(isOpen == false)
      {
         isOpen = true;
         tx = getMovieClip("tx");
         this.addChild(tx);
         tx.play();
         self = this;
         tx.addFrameScript(tx.totalFrames - 1,(function():*
         {
            var delay:Function;
            return delay = function():void
            {
               self.addEventListener("enterFrame",onFrame);
               self.removeChild(tx);
               tx.stop();
               tx = null;
            };
         })());
      }
   }
   
   override public function playSecredTX() : void
   {
      var self:Sprite;
      tx = getMovieClip("tx");
      this.addChild(tx);
      tx.play();
      self = this;
      tx.addFrameScript(tx.totalFrames - 1,(function():*
      {
         var delay:Function;
         return delay = function():void
         {
            if(self.contains(tx))
            {
               self.removeChild(tx);
            }
            tx.stop();
            tx = null;
         };
      })());
   }
   
   override protected function onClick(param1:MouseEvent) : void
   {
      var _loc2_:String = null;
      var _loc3_:WarnBar = null;
      if(devLocal_vo.consumePointTicket > 0)
      {
         if(devLocal_vo.consumePointTicket > UserModelManager.getIns().getCurretPlayerInfo().pointTicket)
         {
            CreateComponent.createAutoWarnBar("点券不足");
         }
         else
         {
            _loc2_ = "你确定要花费" + devLocal_vo.consumePointTicket + "点券购买" + propBody.prop.Name + "x" + devLocal_vo.num + "?";
            _loc3_ = CreateComponent.createWarnBar(_loc2_);
            _loc3_.newAddEventListener("sure",onWarn);
         }
      }
      else
      {
         sendMessage();
      }
   }
   
   private function onWarn(param1:MoonEvent) : void
   {
      var _loc2_:WarnBar = param1.currentTarget as WarnBar;
      _loc2_.newRemoveEventListener("sure",onWarn);
      _loc2_ = null;
      sendMessage();
   }
   
   private function sendMessage() : void
   {
      if(devLocal_vo.consumeSpirit > 0)
      {
         if(devLocal_vo.consumeSpirit > UserModelManager.getIns().getCurretPlayerInfo().spirit)
         {
            CreateComponent.createAutoWarnBar("灵魂不足");
            return;
         }
      }
      var _loc1_:int = ShopModelManager.getIns().secretStallNum;
      _loc1_ += VipModelManager.getIns().vipVo.stallNum - VipModelManager.getIns().vipInfoVo.secretStallNum;
      if(type == 1 && _loc1_ == 0)
      {
         CreateComponent.createAutoWarnBar("次数已用尽");
         return;
      }
      var _loc2_:int = int(name.split("_")[1]);
      data = {
         "stallId":_loc2_,
         "type":type
      };
      this.newDispatchEvent("BUY",data);
   }
   
   override public function removeBackEvent() : void
   {
      backMc.removeEvent();
      backMc.isButtonModel = false;
      backMc.newRemoveEventListener("event-up",onMouseUp);
   }
   
   private function onMouseUp(param1:MoonEvent) : void
   {
      removeBackEvent();
      this.newDispatchEvent("OPEN");
   }
   
   private function updateMainPanel() : void
   {
      if(mainPanel)
      {
         this.removeChild(mainPanel);
         mainPanel.btn_gm.removeEventListener("click",onClick);
         mainPanel = null;
      }
      mainPanel = getMovieClip("BuyItemStall");
      mainPanel.btn_gm.addEventListener("click",onClick);
      this.addChild(mainPanel);
      addPropBody(-31,40);
      nameTxt = createText(-58,122,16776960,true,"center");
      priceTxt = createText(-58,152,0,false,"center");
      updateProp();
   }
   
   private function updateProp() : void
   {
      var _loc1_:Prop = null;
      if(devLocal_vo)
      {
         _loc1_ = new Prop(devLocal_vo.itemId);
         propBody.addProp(_loc1_);
         propBody.addFenShu(devLocal_vo.num.toString());
         nameTxt.text = _loc1_.Name;
         if(devLocal_vo.consumeSpirit > 0)
         {
            priceTxt.text = devLocal_vo.consumeSpirit.toString() + "灵魂";
         }
         else
         {
            priceTxt.text = devLocal_vo.consumePointTicket.toString() + "点券";
         }
      }
   }
   
   protected function onFrame(param1:Event) : void
   {
      if(backMc.buttonmc)
      {
         backMc.buttonmc.rotationY += 10;
         mainPanel.rotationY += 10;
         if(backMc.buttonmc.rotationY > 90)
         {
            backMc.buttonmc.visible = false;
            mainPanel.visible = true;
         }
         if(backMc.buttonmc.rotationY > 180)
         {
            updateMainPanel();
            this.removeEventListener("enterFrame",onFrame);
         }
      }
   }
}
