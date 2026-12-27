package modules.integralActivity.view
{
   import models.vo.module.ShopVo;
   import modules.basic.BasicView;
   import modules.shop.model.ShopModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class IntegralShopView extends BasicView
   {
      
      protected var shopItemVos:Vector.<ShopItem> = new Vector.<ShopItem>();
      
      protected var number:int = 9;
      
      protected var numPagebar:McTabBar;
      
      public function IntegralShopView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "integralActivity";
      }
      
      override protected function render() : void
      {
         addShopItem();
         createNumPageBar();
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
         ShopModelManager.getIns().shopType = 9;
         var _loc1_:Vector.<ShopVo> = ShopModelManager.getIns().getCurrentPageVector(number,0);
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc2_ = new ShopItem();
            _loc2_.setData(_loc1_[_loc3_]);
            _loc2_.newAddEventListener("buy",onBuyProp);
            _loc2_.x = 132 + int(_loc3_ % 3) * (_loc2_.width + 3);
            _loc2_.y = 142 + int(_loc3_ / 3) * (_loc2_.height + 3);
            _loc2_.name = "item_" + (int(_loc3_ + 1));
            this.addChild(_loc2_);
            shopItemVos.push(_loc2_);
            _loc3_++;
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
         numPagebar = getNumMcTabBar(680,500,_loc1_);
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
      
      public function updateItem() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < shopItemVos.length)
         {
            shopItemVos[_loc1_].checkLimit();
            _loc1_++;
         }
      }
      
      protected function onBuyProp(param1:MoonEvent) : void
      {
         this.newDispatchEvent("BUY",param1.data);
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         _loc2_ = 0;
         while(_loc2_ < shopItemVos.length)
         {
            _loc1_ = shopItemVos[_loc2_];
            _loc1_.newRemoveEventListener("buy",onBuyProp);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         shopItemVos = null;
      }
   }
}

import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.ShopVo;
import modules.basic.BasicView;
import modules.integralActivity.model.IntegralModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.prop.Prop;
import modules.utils.prop.PropBody;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class ShopItem extends BasicView
{
   
   public static const BUY:String = "buy";
   
   public var vo:ShopVo;
   
   protected var propBody:PropBody;
   
   protected var nameTxt:TextField;
   
   protected var priceTxt:TextField;
   
   protected var limitTxt:TextField;
   
   public var data:Object;
   
   public function ShopItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "integralActivity";
      mainPanel = getMovieClip("BuyItem");
      this.addChild(mainPanel);
      addPropBody(22,15);
      nameTxt = createText(85,17,16777215,"left");
      priceTxt = createText(85,43,0,false,"left",14);
      limitTxt = CreateComponent.createTextField(14,77,78,23,"center",16);
      this.addChild(limitTxt);
      mainPanel.btn_dh.addEventListener("click",onClick);
      mainPanel.yskIcon.visible = false;
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      if(vo.integral > IntegralModelManager.getIns().integral)
      {
         CreateComponent.createAutoWarnBar("积分不足");
         return;
      }
      data = {"goodsId":vo.id,"num":1};
      this.newDispatchEvent("buy",data);
   }
   
   protected function addPropBody(param1:int, param2:int) : void
   {
      propBody = new PropBody(MaterialManager.getIns().getMovieClip("min_body"));
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      propBody.x = param1;
      propBody.y = param2;
      mainPanel.addChild(propBody);
   }
   
   protected function onMouseOver(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop)
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_,"mall");
      }
   }
   
   protected function createText(param1:int, param2:int, param3:uint, param4:Boolean = true, param5:String = "left", param6:int = 18) : TextField
   {
      var _loc7_:TextField = CreateComponent.createTextField(param1,param2,110,25,param5,16,param3,param4);
      mainPanel.addChild(_loc7_);
      return _loc7_;
   }
   
   public function setData(param1:Object, param2:int = 0) : void
   {
      vo = ShopVo(param1);
      var _loc3_:Prop = new Prop(vo.itemId);
      propBody.addProp(_loc3_);
      nameTxt.text = vo.name;
      priceTxt.text = vo.integral.toString() + "积分";
      checkLimit();
   }
   
   public function checkLimit() : void
   {
      var _loc3_:int = 0;
      var _loc2_:Object = null;
      var _loc1_:int = 0;
      var _loc4_:int = 0;
      limitTxt.text = "";
      mainPanel.btn_dh.visible = true;
      if(vo.purchaseMaxNum > 0)
      {
         _loc3_ = int(vo.purchaseMaxNum);
         _loc2_ = IntegralModelManager.getIns().shopBuyNum;
         for(var _loc5_:String in _loc2_)
         {
            _loc1_ = int(_loc5_);
            _loc4_ = int(_loc2_[_loc5_]);
            if(_loc1_ == vo.id)
            {
               _loc3_ -= _loc4_;
               break;
            }
         }
         if(_loc3_ > 0)
         {
            limitTxt.text = "限购" + _loc3_ + "次";
         }
         else
         {
            limitTxt.text = "已售空";
            mainPanel.btn_dh.visible = false;
         }
      }
   }
   
   override public function dispose() : void
   {
      mainPanel.btn_dh.removeEventListener("click",onClick);
      propBody.removeEvent();
      propBody.newRemoveEventListener("mouseOver",onMouseOver);
      propBody.dispose();
      propBody = null;
   }
}
