package modules.soulMap
{
   import flash.display.MovieClip;
   import models.managers.ClickRoleHead;
   import modules.ModuleBasic;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McMoreButton;
   
   public class SoulMapModule extends ModuleBasic
   {
      
      private var roleHead:ClickRoleHead;
      
      private var bg:MovieClip;
      
      private var btnChange:McMoreButton;
      
      public function SoulMapModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "soulMap";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         this.createRoleHead();
         bg = this.getMc("bg");
         btnChange = this.createMcMoreButton("btn_change",mainContent);
      }
      
      private function createRoleHead() : void
      {
         roleHead = new ClickRoleHead();
         roleHead.initPlayerHeadP1(12);
         this.addChild(roleHead);
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         btnChange.currentPage = 1 - btnChange.currentPage;
         bg.gotoAndStop(btnChange.currentPage + 1);
      }
      
      public function get isDifficulty() : Boolean
      {
         return btnChange.currentPage == 1;
      }
      
      override public function destroy() : void
      {
         if(roleHead)
         {
            roleHead.removeFromParent(true);
            roleHead = null;
         }
         super.destroy();
      }
   }
}

