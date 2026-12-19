package modules.shop.view
{
   import flash.text.TextField;
   import modules.fishing.model.FishingProxy;
   import modules.utils.Unify;
   
   public class ShopFishView extends ShopArenaView
   {
      
      private var txt1:TextField;
      
      private var txt2:TextField;
      
      private var txt3:TextField;
      
      public function ShopFishView()
      {
         super();
         setTitle(21);
         var _loc1_:TextField = this.createTitleText(450,500,60,Unify.getEndTimeById(FishingProxy.config.activeId,false),0,"center",18,16777215,true);
         mainPanel.addChild(_loc1_);
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "shop";
         mainPanel = getMovieClip("shop_arena");
         bg = this.getMc("bg");
         if(bg)
         {
            bg.gotoAndStop(6);
         }
         txt1 = createText(589,105,16777215);
         txt2 = createText(669,105,16777215);
         txt3 = createText(749,105,16777215);
         updateMoney();
      }
      
      override public function updateMoney() : void
      {
         txt1.text = "" + Unify.currPlayer.itemsBag.getItemNumById(143200015);
         txt2.text = "" + Unify.currPlayer.itemsBag.getItemNumById(143200016);
         txt3.text = "" + Unify.currPlayer.itemsBag.getItemNumById(143200017);
      }
   }
}

