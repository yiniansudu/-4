package modules.rechargeGift
{
   import com.ywxgame.models.manager.RechargeManager;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import modules.BasicModule;
   import modules.shop.model.ShopModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class RechargeGiftModule extends BasicModule
   {
      
      protected var tabbar:McTabBar;
      
      protected var txtTicket:TextField;
      
      protected var txtBaoQuan:TextField;
      
      protected var array:Array;
      
      public function RechargeGiftModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         this.createTitleText(141,512,663,"",318,"center",18,16777215,true);
         txtTicket = this.createTextField(388,111,133,25,"left",18,16770464,true);
         txtBaoQuan = this.createTextField(625,111,133,25,"left",18,16770464,true);
         ShopModelManager.getIns().shopType = 20;
         tabbar = this.getMcTabBar(["btn_1","btn_2"],mainPanel);
         tabbar.tabbarIndex = 0;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar)
         {
            this.newDispatchEvent("change",tabbar.tabbarIndex);
            this.update();
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = RechargeManager.getIns().gem1;
         LocalHold.showMsg("回归" + RechargeManager.getIns().gem1);
         txtTicket.text = "当前充值点券：" + _loc1_;
         if(tabbar.tabbarIndex == 0)
         {
            _loc2_ = _loc1_ - CommonConfig.rechargeMaxNum;
            _loc2_ = _loc2_ > 0 ? _loc2_ : 0;
            txtBaoQuan.text = "额外充值点券：" + _loc2_;
         }
         else
         {
            txtBaoQuan.text = "宝券：" + UserModelManager.getIns().getCurretPlayerInfo().baoQuan;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

