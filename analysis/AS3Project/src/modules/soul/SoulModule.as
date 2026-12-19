package modules.soul
{
   import modules.ModuleBasic;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class SoulModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      public function SoulModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function setInitData(param1:Object) : void
      {
         if(param1.paramData)
         {
            tabbar.tabbarIndex = param1.paramData;
         }
         else
         {
            tabbar.tabbarIndex = 0;
         }
      }
      
      override public function initialization() : void
      {
         this.moduleName = "soul";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         tabbar = this.getMcTabBar(["btn_1","btn_2","btn_3","btn_4","btn_5","btn_6","btn_7"],mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
            mainContent["btn_handbook"].visible = tabbar.tabbarIndex == 4;
            mainContent["bg"].gotoAndStop(tabbar.tabbarIndex == 5 ? 2 : 1);
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

