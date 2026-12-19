package modules.shop.view
{
   import flash.text.TextField;
   import models.managers.UserModelManager;
   
   public class ShopZMHYView extends ShopArenaView
   {
      
      private var ybTxt:TextField;
      
      public function ShopZMHYView()
      {
         super();
         setTitle(12);
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         mainPanel = getMovieClip("shop_arena");
         bg = this.getMc("bg");
         if(bg)
         {
            bg.gotoAndStop(2);
         }
         ybTxt = createText(160,112,16776960);
         moneyTxt = createText(600,112,16776960);
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         ybTxt.text = "萌哥的假发:" + UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(143300012);
         moneyTxt.text = "汪汪拼图:" + UserModelManager.getIns().getCurretPlayerInfo().itemsBag.getItemNumById(143300013);
      }
   }
}

