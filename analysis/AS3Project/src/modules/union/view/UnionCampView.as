package modules.union.view
{
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class UnionCampView extends UnionBasicView
   {
      
      private var tabbar:McTabBar;
      
      private var text:TextField;
      
      public function UnionCampView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         super.initialization();
         mainPanel = getMovieClip("union_camp");
         tabbar = getMcTabBar(["btn_ql","btn_bh","btn_zq","btn_xw"],mainPanel);
         tabbar.tabbarIndex = -1;
         text = CreateComponent.createTextField(316,480,350,27,"none",18);
         text.mouseEnabled = true;
         mainPanel.addChild(text);
         var _loc2_:String = "https://my.4399.com/forums/thread-61308657";
         var _loc1_:String = "<font color=\'#FFCC00\'><u><a href=\'" + _loc2_ + "\' target=\'_blank\'>前往群组申请阵营，获得联盟旗帜》</a></u></font>";
         text.htmlText = _loc1_;
      }
      
      override protected function render() : void
      {
         this.addChild(mainPanel);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex >= 0)
         {
            imageIsGray(mainPanel["btn_qd"],false);
            mainPanel["btn_qd"].mouseEnabled = true;
         }
      }
      
      public function update() : void
      {
         imageIsGray(mainPanel["btn_qd"],true);
         mainPanel["btn_qd"].mouseEnabled = false;
         tabbar.tabbarIndex = -1;
      }
      
      public function get campId() : int
      {
         return tabbar.tabbarIndex + 1;
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.dispose();
         }
         super.dispose();
      }
   }
}

