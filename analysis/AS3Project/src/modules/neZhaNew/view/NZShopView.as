package modules.neZhaNew.view
{
   import flash.text.TextField;
   import modules.mall.model.MallModelManager;
   import modules.mall.view.BuyItem;
   import modules.mall.view.MallBasicView;
   import modules.utils.Unify;
   
   public class NZShopView extends MallBasicView
   {
      
      private var txtMoeny:TextField;
      
      public function NZShopView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("shopView");
         MallModelManager.getIns().updateMallVo();
         showBuyItem(1);
         setMallVo(MallModelManager.getIns().neZhaNewVos);
         this.txtMoeny = this.createTextField(736,78,96,25,"left",18,16776960);
         this.update();
         super.render();
      }
      
      override protected function showBuyItem(param1:int = 1) : void
      {
         var _loc5_:BuyItem = null;
         onePageNum = 9;
         var _loc6_:int = 0;
         var _loc4_:int = 3;
         var _loc2_:int = 0;
         var _loc3_:int = 4;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc5_ = new ShopBuyItem();
            this.addChild(_loc5_);
            buyItems.push(_loc5_);
            _loc5_.x = 78 + int(_loc6_ % _loc4_) * (_loc2_ + _loc5_.width);
            _loc5_.y = 114 + int(_loc6_ / _loc4_) * (_loc3_ + _loc5_.height);
            _loc6_++;
         }
      }
      
      protected function updateMoney() : void
      {
         txtMoeny.text = String(Unify.ticket);
      }
      
      override public function update() : void
      {
         updateMoney();
         createNumPageBarNew(475,512);
      }
      
      public function updateCurrPage() : void
      {
         updateMoney();
         txtMoeny.text = String(Unify.ticket);
      }
   }
}

import modules.mall.view.BuyItem;

class ShopBuyItem extends BuyItem
{
   
   public function ShopBuyItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "neZhaNew";
      mainPanel = getMovieClip("item_panel");
      this.addChild(mainPanel);
      this.createChild();
   }
}
