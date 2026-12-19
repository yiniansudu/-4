package modules.oldPlayer
{
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import modules.BasicModule;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class OldPlayerModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      private var txtMoney:TextField;
      
      public function OldPlayerModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         txtMoney = this.createTextField(700,120,157,25,"left",18,16776960,true);
         updateMoney();
         tabbar = this.getMcTabBar(["btn_1","btn_2","btn_3","btn_4"],mainPanel,false);
         tabbar.tabbarIndex = 0;
         this.initTime();
      }
      
      private function initTime() : void
      {
         var _loc2_:Object = Unify.currPlayer.oldPlayerReturn;
         var _loc1_:String = DateModelManager.getIns().getEndTimeTip(_loc2_.expiredTime);
         this.createTitleText(336,522,291,_loc1_,0,"center",16,15395031,true);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         txtMoney.visible = tabbar.tabbarIndex == 1 || tabbar.tabbarIndex == 3;
         this.getMc("ticketBg").visible = txtMoney.visible;
      }
      
      public function updateMoney() : void
      {
         txtMoney.text = Unify.ticketShow;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

