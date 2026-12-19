package modules.shop.view
{
   import flash.text.TextField;
   import modules.shop.model.ShopModelManager;
   
   public class ShopXHJFView extends ShopArenaView
   {
      
      private var ybTxt:TextField;
      
      public function ShopXHJFView()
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
            bg.gotoAndStop(3);
         }
         moneyTxt = createText(600,112,16776960);
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         moneyTxt.x = 622;
         moneyTxt.y = 126;
         if(ShopModelManager.getIns().consumeActivity)
         {
            moneyTxt.text = "积分:" + ShopModelManager.getIns().consumeActivity.score;
         }
      }
   }
}

