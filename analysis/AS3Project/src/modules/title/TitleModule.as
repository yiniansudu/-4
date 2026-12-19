package modules.title
{
   import flash.display.SimpleButton;
   import flash.geom.Point;
   import modules.ModuleBasic;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class TitleModule extends ModuleBasic
   {
      
      private var tabBar:McTabBar;
      
      public function TitleModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         tabBar = getMcTabBar(["btn_qbch","btn_yjhzh"],mainContent);
         initPlayerHead(false,new Point(23,171),new Point(23,300));
      }
      
      override public function initialization() : void
      {
         this.moduleName = "title";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabBar)
         {
            this.backFunction(param1.data);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function setBtnIndex(param1:int) : void
      {
         tabBar.tabbarIndex = param1;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

