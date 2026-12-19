package modules.diZangZhiYuan.view
{
   import models.managers.UserModelManager;
   import modules.shop.model.ShopModelManager;
   import modules.shop.view.ShopBasicView;
   
   public class DZZYShopView extends ShopBasicView
   {
      
      public function DZZYShopView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         ShopModelManager.getIns().shopType = 22;
         px = 127;
         py = 157;
      }
      
      override protected function createTextMoney() : void
      {
         moneyTxt = createText(671,121,16776960);
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.text = "心愿币" + UserModelManager.getIns().getCurretPlayerInfo().xinYuanBi;
      }
   }
}

