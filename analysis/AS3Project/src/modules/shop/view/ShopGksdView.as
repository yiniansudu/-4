package modules.shop.view
{
   import flash.text.TextField;
   import models.managers.BattleModelManager;
   import models.managers.UserModelManager;
   import modules.shop.model.ShopModelManager;
   
   public class ShopGksdView extends ShopArenaView
   {
      
      private var ybTxt:TextField;
      
      private var spirieTxt:TextField;
      
      private var level:int = 2021;
      
      public function ShopGksdView()
      {
         super();
         setTitle(7);
      }
      
      override protected function initialization() : void
      {
         if(BattleModelManager.getIns().levelInfo)
         {
            level = BattleModelManager.getIns().levelInfo.id;
         }
         super.initialization();
         ybTxt = createText(130,100,16776960);
         spirieTxt = createText(130,125,16776960);
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.y = 100;
         moneyTxt.x = 600;
         moneyTxt.text = "竞技币:" + UserModelManager.getIns().getCurretPlayerInfo().arenaCoin;
         if(ybTxt)
         {
            ybTxt.text = "点券:" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
            spirieTxt.text = "灵魂:" + UserModelManager.getIns().getCurretPlayerInfo().spirit;
         }
      }
      
      override protected function addShopItem() : void
      {
         ShopModelManager.getIns().filterCopyShop(level);
         super.addShopItem();
         adjustGksdItemTextHeight();
      }
   }
}

