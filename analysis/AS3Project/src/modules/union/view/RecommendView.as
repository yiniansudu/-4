package modules.union.view
{
   import models.configs.CommonConfig;
   import modules.basic.BasicView;
   import modules.utils.Unify;
   import org.moon.sun.McTabBar;
   
   public class RecommendView extends BasicView
   {
      
      private var tabbar:McTabBar;
      
      public function RecommendView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "union";
         mainPanel = addMovieClip("union_recommend");
         tabbar = this.getMcTabBar(["t1","t2","t3"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      public function get tabbarIndex() : int
      {
         return tabbar.tabbarIndex;
      }
      
      public function get tips() : String
      {
         var _loc1_:String = "";
         var _loc2_:Number = Number(CommonConfig.RecommendUnionPointTicket.split(";")[tabbarIndex]);
         var _loc3_:Number = Number(CommonConfig.RecommendUnionDay.split(";")[tabbarIndex]);
         return Unify.tip(278,[_loc2_,_loc3_]);
      }
      
      override public function dispose() : void
      {
         if(tabbar)
         {
            tabbar.dispose();
            tabbar = null;
         }
         super.dispose();
      }
   }
}

