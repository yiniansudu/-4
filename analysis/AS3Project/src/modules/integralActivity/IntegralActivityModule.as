package modules.integralActivity
{
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.integralActivity.model.IntegralModelManager;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class IntegralActivityModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var moneyTxt:TextField;
      
      private var timeTxt:TextField;
      
      public function IntegralActivityModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "integralActivity";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         createText();
      }
      
      override protected function init() : void
      {
         super.init();
         tabbar = getMcTabBar(["btn1","btn2","btn3","btn4"],mainContent);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            if(Boolean(this.backFunction))
            {
               this.backFunction(tabbar.tabbarIndex);
            }
            timeTxt.text = "";
            if(tabbar.tabbarIndex == 0)
            {
               timeTxt.text = "每个账号每日可领取一次积分\n" + ItemVoManager.getIns().getTipsContentById(155);
            }
            else if(tabbar.tabbarIndex == 1)
            {
               timeTxt.text = ItemVoManager.getIns().getTipsContentById(156);
            }
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      protected function createText() : void
      {
         moneyTxt = CreateComponent.createTextField(703,101,250,25,"left",18,16776960);
         this.addChild(moneyTxt);
         timeTxt = CreateComponent.createTextMultiline(139,497,500,50,"none",18,0,false);
         this.addChild(timeTxt);
         updateMoney();
      }
      
      public function updateMoney() : void
      {
         moneyTxt.text = IntegralModelManager.getIns().integral.toString();
      }
      
      override public function destroy() : void
      {
         tabbar.removeFromParent(true);
         tabbar = null;
         moneyTxt = null;
         timeTxt = null;
         super.destroy();
      }
   }
}

