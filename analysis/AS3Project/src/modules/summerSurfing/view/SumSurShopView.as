package modules.summerSurfing.view
{
   import models.managers.UserModelManager;
   import modules.shop.model.ShopModelManager;
   import modules.shop.view.ShopBasicView;
   
   public class SumSurShopView extends ShopBasicView
   {
      
      public function SumSurShopView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         ShopModelManager.getIns().shopType = 23;
         px = 124;
         py = 136;
         numPagY = 490;
      }
      
      override protected function createTextMoney() : void
      {
         moneyTxt = createText(714,92,16777215);
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.text = "" + UserModelManager.getIns().getCurretPlayerInfo().beiKe;
      }
   }
}

