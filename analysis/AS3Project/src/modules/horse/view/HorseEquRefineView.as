package modules.horse.view
{
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class HorseEquRefineView extends BasicView
   {
      
      protected var tabbar:McTabBar;
      
      public function HorseEquRefineView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "horse";
         mainPanel = getMovieClip("refine_panel");
         this.addChild(mainPanel);
         tabbar = getMcTabBar(["btn_1","btn_2","btn_3"],mainPanel);
      }
      
      public function initTabbar(param1:int = 0) : void
      {
         tabbar.tabbarIndex = param1;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("OPEN_REFINE_MODULE",tabbar.tabbarIndex);
      }
   }
}

