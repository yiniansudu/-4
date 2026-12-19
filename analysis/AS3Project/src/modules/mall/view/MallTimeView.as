package modules.mall.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.mall.model.MallModelManager;
   import modules.utils.CreateComponent;
   
   public class MallTimeView extends MallBasicView
   {
      
      private var pointTicket:TextField;
      
      public function MallTimeView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "mall";
         mainPanel = getMovieClip("mall_time");
         this.addChild(mainPanel);
         showBuyItem();
         setMallVo(MallModelManager.getIns().timeVos);
         pointTicket = CreateComponent.createTextField(220,481,104,25,"left",18,16776960);
         mainPanel.addChild(pointTicket);
         createNumPageBarNew(580,478);
         updateMoney();
         if(MallModelManager.getIns().timeVos.length > 0)
         {
            mainPanel.icon.visible = false;
         }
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
            _loc5_ = new BuyItemTime();
            this.addChild(_loc5_);
            buyItems.push(_loc5_);
            _loc5_.x = 234 + int(_loc6_ % _loc4_) * (_loc2_ + _loc5_.width);
            _loc5_.y = 140 + int(_loc6_ / _loc4_) * (_loc3_ + _loc5_.height);
            _loc6_++;
         }
      }
      
      public function updateMoney() : void
      {
         pointTicket.text = UserModelManager.getIns().getCurretPlayerInfo().pointTicket + "";
      }
      
      override public function update() : void
      {
         onNumPageHandler(this.recordPage);
         updateMoney();
      }
   }
}

