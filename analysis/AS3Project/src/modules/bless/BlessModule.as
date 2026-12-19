package modules.bless
{
   import flash.display.SimpleButton;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.bless.model.BlessModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class BlessModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      public function BlessModule(param1:Object)
      {
         BlessModelManager.getIns().propId = int(param1);
         BlessModelManager.getIns().propVo = ItemVoManager.getIns().getPropVoById(int(param1));
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "bless";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         tabbar = getMcTabBar(["btn1","btn2"],mainContent);
         mainContent.icon.gotoAndStop(BlessModelManager.getIns().propVo.rewardId);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.backFunction(tabbar.tabbarIndex);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

