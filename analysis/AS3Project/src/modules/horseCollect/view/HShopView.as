package modules.horseCollect.view
{
   import modules.basic.BasicViewNumPage;
   import modules.mall.model.MallModelManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class HShopView extends BasicViewNumPage
   {
      
      protected var items:Array = [];
      
      protected var array:Array = [];
      
      public function HShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ShopItem = null;
         mainPanel = addMovieClip("shop_panel");
         super.render();
         MallModelManager.getIns().updateMallVo();
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new ShopItem(this.moduleName);
            _loc1_.newAddEventListener("event-up",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,25,25,142,152);
         array = MallModelManager.getIns().horseCollectShopBagVos;
         total = array.length;
         createNumPageBar(total,450,496);
      }
      
      protected function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-up",param1.data);
      }
      
      public function update() : void
      {
         updateViewer(recordPage);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:ShopItem = null;
         var _loc3_:int = 0;
         Unify.hide(items);
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            _loc3_ = getIndex(_loc4_);
            if(_loc3_ < array.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(array[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

import flash.display.MovieClip;
import models.vo.module.MallVo;
import modules.mall.view.BuyItemGiftBag;
import modules.utils.CreateComponent;
import modules.utils.prop.PropBody;

class ShopItem extends BuyItemGiftBag
{
   
   public function ShopItem(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.mainPanel = this.addMovieClip("shopItem");
      nameTxt = CreateComponent.createTextField(6,101,190,24,"center",16);
      oldPriceTxt = CreateComponent.createTextField(6,130,190,24,"center",16,0,false);
      priceTxt = CreateComponent.createTextField(6,160,190,24,"center",18,16776960);
      remainTxt = CreateComponent.createTextField(6,190,190,24,"center",16,0,false);
      timeTxt = CreateComponent.createTextField(6,220,190,24,"center",16,16737792,false);
      discountTxt = CreateComponent.createTextField(26,230,50,24,"center",16,16774656,false);
      discountTxt.rotation = 45;
      mainPanel.addChild(nameTxt);
      mainPanel.addChild(oldPriceTxt);
      mainPanel.addChild(priceTxt);
      mainPanel.addChild(remainTxt);
      mainPanel.addChild(timeTxt);
      mainPanel.addChild(discountTxt);
      var _loc1_:MovieClip = mainPanel["propBg"];
      _loc1_.x = _loc1_.y = 0;
      propBody = new PropBody(_loc1_);
      propBody.x = 69;
      propBody.y = 26;
      this.addChild(propBody);
      mainPanel["btn_gm"].addEventListener("click",onClick);
      propBody.addEvent();
      propBody.newAddEventListener("mouseOver",onMouseOver);
      propBody.newAddEventListener("click",onClickProp);
      mainPanel.sign_mc.gotoAndStop(mainPanel.sign_mc.totalFrames);
   }
   
   public function setData(param1:Object) : void
   {
      this.mallVo = param1 as MallVo;
   }
}
