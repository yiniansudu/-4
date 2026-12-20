package modules.mall.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.mall.model.MallModelManager;
   import modules.utils.CreateComponent;
   
   public class MallGiftBagView extends MallBasicView
   {
      
      private var spirit:TextField;
      
      private var pointTicket:TextField;
      
      public function MallGiftBagView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         mainPanel = getMovieClip("mall_gift_bag");
         this.addChild(mainPanel);
         showBuyItem();
         setMallVo(MallModelManager.getIns().getFilteredGiftBags());
         spirit = CreateComponent.createTextField(250,119,104,25,"left",18);
         pointTicket = CreateComponent.createTextField(651,117,104,25,"left",18,16776960);
         mainPanel.addChild(spirit);
         mainPanel.addChild(pointTicket);
         createNumPageBarNew(470,505);
         updateMoney();
      }
      
      override protected function showBuyItem(param1:int = 1) : void
      {
         var _loc5_:BuyItemGiftBag = null;
         var _loc6_:int = 0;
         onePageNum = 3;
         var _loc4_:int = 3;
         var _loc2_:int = 3;
         var _loc3_:int = 3;
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc5_ = new BuyItemGiftBag();
            this.addChild(_loc5_);
            buyItems.push(_loc5_);
            _loc5_.x = 179 + int(_loc6_ % _loc4_) * (_loc2_ + _loc5_.width);
            _loc5_.y = 160 + int(_loc6_ / _loc4_) * (_loc3_ + _loc5_.height);
            _loc6_++;
         }
      }
      
      public function updateMoney() : void
      {
         spirit.text = UserModelManager.getIns().getCurretPlayerInfo().spirit + "";
         pointTicket.text = UserModelManager.getIns().getCurretPlayerInfo().pointTicket + "";
      }
      
      override public function update() : void
      {
         onNumPageHandler(this.recordPage);
         updateMoney();
      }
   }
}

