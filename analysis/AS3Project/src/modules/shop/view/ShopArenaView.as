package modules.shop.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import models.vo.module.ActivityVo;
   import models.vo.module.ShopVo;
   import modules.basic.BasicView;
   import modules.shop.model.ShopModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ShopArenaView extends BasicView
   {
      
      protected var shopItemVos:Vector.<ShopItem> = new Vector.<ShopItem>();
      
      protected var number:int = 9;
      
      protected var numPagebar:McTabBar;
      
      protected var moneyTxt:TextField;
      
      protected var type:int;
      
      protected var pointText:TextField;
      
      protected var txtTime:TextField;
      
      protected var bg:MovieClip;
      
      protected var numPagX:int = 480;
      
      protected var numPagY:int = 515;
      
      public function ShopArenaView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         mainPanel = getMovieClip("shop_arena");
         bg = this.getMc("bg");
         moneyTxt = createText(722,112,16776960);
         pointText = createText(125,112,16776960);
         txtTime = createText(640,510,16776960);
         updateMoney();
      }
      
      public function setTitle(param1:int) : void
      {
         mainPanel.title.gotoAndStop(param1);
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
         addShopItem();
         createNumPageBar();
      }
      
      protected function createText(param1:int, param2:int, param3:uint) : TextField
      {
         var _loc4_:TextField = CreateComponent.createTextField(param1,param2,250,25,"left",18,param3);
         mainPanel.addChild(_loc4_);
         return _loc4_;
      }
      
      protected function removeShopItems() : void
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
      
      protected function addShopItem() : void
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
            _loc2_.x = 127 + int(_loc3_ % 3) * (_loc2_.width + 3);
            _loc2_.y = 157 + int(_loc3_ / 3) * (_loc2_.height + 3);
            _loc2_.name = "item_" + (int(_loc3_ + 1));
            mainPanel.addChild(_loc2_);
            shopItemVos.push(_loc2_);
            _loc3_++;
         }
      }

      protected function adjustGksdItemTextHeight() : void
      {
         for each(var item:ShopItem in shopItemVos)
         {
            item.adjustGksdTextHeight();
         }
      }
      
      protected function removeNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
      }
      
      protected function createNumPageBar() : void
      {
         removeNumPageBar();
         var _loc1_:int = Math.ceil(ShopModelManager.getIns().newShopVos.length / number);
         numPagebar = getNumMcTabBar(numPagX,numPagY,_loc1_);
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
      
      protected function onBuyProp(param1:MoonEvent) : void
      {
         this.newDispatchEvent("BUY",param1.data);
      }
      
      public function updateMoney() : void
      {
         moneyTxt.text = UserModelManager.getIns().getCurretPlayerInfo().arenaCoin.toString();
         pointText.text = "点券：" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
      }
      
      public function weekBuyGoods(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:ShopItem = null;
         _loc3_ = 0;
         while(_loc3_ < shopItemVos.length)
         {
            _loc2_ = shopItemVos[_loc3_];
            if(_loc2_.vo && _loc2_.vo.itemId == param1)
            {
               _loc2_.checkShopLimit();
            }
            _loc3_++;
         }
      }
      
      protected function createCloseTimeTxt(param1:String) : void
      {
         var _loc2_:TextField = CreateComponent.createTextField(130,515,270,25,"left",18);
         _loc2_.text = param1;
         mainPanel.addChild(_loc2_);
      }
      
      public function setType(param1:int) : void
      {
         this.type = param1;
      }
      
      public function getCloseTimeTip(param1:Number) : String
      {
         var _loc2_:String = null;
         var _loc3_:String = "商店关闭时间：";
         var _loc4_:ActivityVo = Unify.vo(param1,"Activity.xml");
         if(_loc4_)
         {
            _loc2_ = _loc4_.underTime.split("-")[0];
            _loc2_ = Unify.getReplaces(_loc2_,["年","月"],"/") + "日";
            _loc3_ += _loc2_;
         }
         else
         {
            _loc3_ += "无活动id" + param1;
         }
         return _loc3_;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < shopItemVos.length)
         {
            _loc1_ = shopItemVos[_loc2_];
            _loc1_.newRemoveEventListener("BUY",onBuyProp);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         shopItemVos = null;
         removeNumPageBar();
      }
   }
}

import flash.events.MouseEvent;
import models.managers.RecordNewManager;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.ShopVo;
import models.vo.players.ItemVo;
import modules.shop.view.ShopItemBasic;
import modules.union.model.UnionModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;

class ShopItem extends ShopItemBasic
{
   
   public function ShopItem()
   {
      super();
   }

   public function adjustGksdTextHeight() : void
   {
      nameTxt.scaleY = 1.12;
      priceTxt.scaleY = 1.12;
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "shop";
      mainPanel = getMovieClip("BuyItemArena");
      this.addChild(mainPanel);
      addPropBody(22,15);
      nameTxt = createText(85,17,16777215,"left");
      priceTxt = createText(85,43,0,false,"left",14);
      limitBg = this.getMc("limitBg");
      this.addChild(limitBg);
      limitTxt = CreateComponent.createTextField(3,33,22,20,"center",14,16777215,true);
      this.addChild(limitTxt);
      mainPanel.btn_gm.addEventListener("click",onClick);
      mainPanel.btn_dh.addEventListener("click",onClick);
      icon = getMc("icon");
      if(icon)
      {
         icon.addEventListener("mouseOver",onMover);
      }
      mcNumberBar = getMcNumberBar();
   }
   
   override protected function onClick(param1:MouseEvent) : void
   {
      var warnBar:WarnBar;
      var itemVo:ItemVo;
      var name:String;
      var e:MouseEvent = param1;
      var num:int = int(mainPanel.txt_sl.text);
      if(limitTxt.text == "0")
      {
         CreateComponent.createAutoWarnBar("本期限购已用完");
         return;
      }
      if(num <= 0)
      {
         alert(0,"请输入正确的数值");
         return;
      }
      if(vo.jjcMoney > 0)
      {
         if(vo.jjcMoney > UserModelManager.getIns().getCurretPlayerInfo().arenaCoin)
         {
            CreateComponent.createAutoWarnBar("竞技币不足");
            return;
         }
      }
      if(vo.petjjcMoney > 0)
      {
         if(vo.petjjcMoney > UserModelManager.getIns().getCurretPlayerInfo().petArenaCoin)
         {
            CreateComponent.createAutoWarnBar("斗宠积分不足");
            return;
         }
      }
      if(vo.yuanxiaoMoney > 0)
      {
         if(vo.yuanxiaoMoney > RecordNewManager.getIns().yuanxiaoCoin)
         {
            CreateComponent.createAutoWarnBar("元宵积分不足");
            return;
         }
      }
      if(vo.needDevote > 0)
      {
         if(UnionModelManager.getIns().personData)
         {
            if(vo.needDevote > UnionModelManager.getIns().personData.totalContribution)
            {
               CreateComponent.createAutoWarnBar("个人贡献不足");
               return;
            }
         }
      }
      if(vo.plantPoints > 0)
      {
         if(vo.plantPoints > UserModelManager.getIns().getCurretPlayerInfo().composeSeed.points)
         {
            CreateComponent.createAutoWarnBar("灵液不足");
            return;
         }
      }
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
                  newDispatchEvent("BUY",data);
               };
            })());
         }
         return;
      }
      if(int(vo.changeID) > 0)
      {
         itemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(int(vo.changeID));
         if(!itemVo || int(vo.purchaseNum) * num > itemVo.count)
         {
            name = ItemVoManager.getIns().getPropName(int(vo.changeID));
            CreateComponent.createAutoWarnBar(name + "数量不足");
            return;
         }
      }
      data = {
         "goodsId":vo.id,
         "num":num
      };
      this.newDispatchEvent("BUY",data);
      mcNumberBar.reset();
   }
   
   override protected function addPropBody(param1:int, param2:int) : void
   {
      propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      propBody.x = param1;
      propBody.y = param2;
      mainPanel.addChild(propBody);
   }
   
   override protected function onMouseOver(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
      }
   }
   
   override public function setData(param1:Object, param2:int = 0) : void
   {
      vo = ShopVo(param1);
      var _loc3_:Prop = new Prop(vo.itemId);
      propBody.addProp(_loc3_);
      mainPanel.btn_gm.visible = true;
      mainPanel.btn_dh.visible = false;
      propBody.addFenShu(vo.num.toString());
      setOfferName(_loc3_);
      if(vo.jjcMoney > 0)
      {
         priceTxt.text = vo.jjcMoney.toString() + "竞技币";
      }
      else if(vo.petjjcMoney > 0)
      {
         priceTxt.text = vo.petjjcMoney.toString() + "斗宠积分";
      }
      else if(vo.yuanxiaoMoney > 0)
      {
         priceTxt.text = vo.yuanxiaoMoney.toString() + "元宵积分";
      }
      else if(vo.consumeSpirit > 0)
      {
         priceTxt.text = vo.consumeSpirit.toString() + "灵魂";
      }
      else if(vo.consumeYB > 0)
      {
         priceTxt.text = vo.consumeYB.toString() + "点券";
      }
      else if(vo.needDevote > 0)
      {
         priceTxt.text = vo.needDevote.toString() + "贡献";
      }
      else if(vo.bonusPoints > 0)
      {
         priceTxt.text = vo.bonusPoints.toString() + "积分";
      }
      else if(vo.plantPoints > 0)
      {
         priceTxt.text = vo.plantPoints.toString() + "灵液";
      }
      else if(int(vo.changeID) > 0)
      {
         mainPanel.btn_gm.visible = false;
         mainPanel.btn_dh.visible = true;
         priceTxt.text = ItemVoManager.getIns().getPropName(int(vo.changeID)) + "x" + vo.purchaseNum;
         if(vo.type == 6)
         {
            if(vo.itemId == 196400062) nameTxt.text = "珍券·八选一";
            if(vo.itemId == 196400055) nameTxt.text = "金券·七选一";
            if(vo.itemId == 196400048) nameTxt.text = "普券·六选一";
            if(vo.itemId == 196400062 || vo.itemId == 196400055 || vo.itemId == 196400048)
               priceTxt.text = priceTxt.text.replace("满天赋宠物兑换","满天赋宠物");
         }
      }
      priceTxt.scaleX = 1;
      priceTxt.width = Math.max(110,priceTxt.textWidth + 4);
      priceTxt.scaleX = 110 / priceTxt.width;
      if(mcNumberBar)
      {
         mcNumberBar.reset();
      }
      checkShopLimit();
      checkShopTime();
      if(vo.canMoreBuy == 1)
      {
         this.shows(["numBg","btn_1","btn_2","txt_sl"]);
      }
      else
      {
         this.hides(["numBg","btn_1","btn_2","txt_sl"]);
      }
   }
}
