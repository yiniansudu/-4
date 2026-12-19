package modules.activityAlone.view
{
   import flash.text.TextField;
   import models.proxys.RequestProxy;
   import modules.shop.model.ShopModelManager;
   
   public class YearMin extends CommonDifficulty
   {
      
      private var txtNum2:TextField;
      
      public function YearMin()
      {
         super();
      }
      
      override protected function setMainPanel() : void
      {
         mainPanel = addMovieClip("yearMin");
      }
      
      override protected function setView() : void
      {
         initView();
      }
      
      override protected function initView() : void
      {
         initText();
         btnClose = mainPanel["btn_close"];
         btnClose.addEventListener("click",onClick);
         if(mainPanel["btnShop"])
         {
            btnShop = mainPanel["btnShop"];
            btnShop.addEventListener("click",onClick);
         }
      }
      
      override protected function initText() : void
      {
         txtNum = createTextField(538,347,45,25,"center",18,16777215,true);
         txtNum2 = createTextField(538,396,45,25,"center",18,16777215,true);
         this.createTitleText(447,457,261,"",225,"center",17,16768895,true);
         var _loc1_:RequestProxy = new RequestProxy();
         _loc1_.sendMessage("scene.holidayHandler.getConsumeActivityData",backCall);
      }
      
      protected function backCall(param1:Object) : void
      {
         if(param1.error)
         {
            this.alert(0,param1.error);
            return;
         }
         ShopModelManager.getIns().consumeActivity = param1.consumeActivity;
         txtNum.text = String(param1.consumeActivity.totalScore);
         txtNum2.text = String(param1.consumeActivity.totalScore);
      }
      
      override public function callGoShop() : void
      {
         if(Boolean(goShopHandler))
         {
            goShopHandler(15);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

