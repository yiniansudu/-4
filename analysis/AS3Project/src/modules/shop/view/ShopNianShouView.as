package modules.shop.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   import modules.utils.Unify;
   
   public class ShopNianShouView extends ShopArenaView
   {
      
      private var ybTxt:TextField;
      
      public function ShopNianShouView()
      {
         super();
         setTitle(9);
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         mainPanel = getMovieClip("shop_arena");
         ybTxt = createText(160,112,16776960);
         moneyTxt = createText(600,112,16776960);
         txtTime = createText(585,515,16776960);
         txtTime.text = Unify.tip(939);
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         ybTxt.text = "点券:" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
         moneyTxt.text = "竞技币:" + UserModelManager.getIns().getCurretPlayerInfo().arenaCoin;
      }
   }
}

