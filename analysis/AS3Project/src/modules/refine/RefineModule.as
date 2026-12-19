package modules.refine
{
   import flash.display.SimpleButton;
   import flash.events.Event;
   import modules.ModuleBasic;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   import org.moon.sun.McTabBar;
   
   public class RefineModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var data:Object;
      
      private var szQhBtn:McMoreButton;
      
      private var tabbar2:McTabBar;
      
      public function RefineModule(param1:Object = null)
      {
         this.data = param1;
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "refine";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      override protected function init() : void
      {
         super.init();
         szQhBtn = createMcMoreButton("btn_sz_qh",mainContent);
         tabbar2 = getMcTabBar(["btn_yp_1","btn_yp_2"],mainContent,false);
         tabbar = getMcTabBar(["btn_strengthen","btn_compound","btn_make","btn_dismantle","btn_inlay","btn_rh","btn_sz","btn_yp"],mainContent,false);
         if(data == null)
         {
            tabbar.tabbarIndex = 0;
         }
         else
         {
            tabbar.tabbarIndex = int(data);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(param1.currentTarget == tabbar2)
         {
            this.dispatchEvent(new Event("complete"));
            return;
         }
         this.dispatchEvent(new Event("change"));
         Unify.hide(tabbar2.mcButtons);
         szQhBtn.buttonmc.visible = false;
         if(tabBarIndex == 6)
         {
            szQhBtn.buttonmc.visible = true;
            szQhBtn.currentPage = 0;
         }
         else if(tabBarIndex == 7)
         {
            Unify.show(tabbar2.mcButtons);
            tabbar2.tabbarIndex = 0;
         }
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         szQhBtn.currentPage = 1 - szQhBtn.currentPage;
         this.dispatchEvent(new Event("open"));
      }
      
      public function get tabBarIndex() : int
      {
         if(tabbar)
         {
            return tabbar.tabbarIndex;
         }
         return -1;
      }
      
      public function set tabBarIndex(param1:int) : void
      {
         tabbar && (tabbar.tabbarIndex = param1);
      }
      
      public function get tabBarIndex2() : int
      {
         return tabbar2.tabbarIndex;
      }
      
      public function get szQhIndex() : int
      {
         return szQhBtn.currentPage;
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = int(param1.paramData || 0);
         tabBarIndex = _loc2_;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

