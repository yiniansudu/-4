package modules.mall
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.managers.UserModelManager;
   import modules.ModuleBasic;
   import modules.mall.view.SeekItemView;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class MallModule extends ModuleBasic
   {
      
      private var tabMcBar:McTabBar;
      
      private var pointTicket:TextField;
      
      protected var seekView:SeekItemView;
      
      public function MallModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         createTarBar();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "mall";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         seekView = new SeekItemView(mainContent["seekPanel"]);
         seekView.newAddEventListener("complete",onSeekCom);
         pointTicket = CreateComponent.createTextField(284,520,150,28,"left",23,16776960);
         mainContent.addChild(pointTicket);
         update();
         Unify.doSafeLev1(mainContent);
         mainContent.mallBg.gotoAndStop(CommonConfig.mallBg);
         var _loc1_:TextField = this.createTitleText(680,565,160,"1人民币=1游币=100点券",0,"left",17,16758796,true);
         mainContent.mallBg.addChild(_loc1_);
      }
      
      protected function onSeekCom(param1:MoonEvent) : void
      {
         var _loc2_:Object = param1.data;
         if(_loc2_.type == 0)
         {
            this.newDispatchEvent("event-click",param1.data);
         }
         else
         {
            this.onTabbarChange(null);
         }
      }
      
      private function createTarBar() : void
      {
         var _loc2_:Number = NaN;
         var _loc5_:Array = new Array("btn_tj","btn_dj","btn_sz","btn_zq","btn_cw","btn_gk","btn_ck","btn_cb");
         tabMcBar = getMcTabBar(_loc5_,mainContent);
         tabMcBar.tabbarIndex = 0;
         if(CommonConfig.wingShopDownTime)
         {
            _loc2_ = new Date(CommonConfig.wingShopDownTime.replace("-"," ")).getTime();
            if(GameData.time > _loc2_)
            {
               this.getMc("btn_cb").visible = false;
            }
         }
         var _loc1_:MovieClip = this.getMc("btn_cb");
         var _loc3_:MovieClip = this.getMc("btn_ck");
         var _loc4_:MovieClip = _loc1_.visible ? _loc1_ : _loc3_;
         seekView.getMainPanel().x = _loc4_.x + _loc4_.width + 5;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         trace("tabMcBar===" + tabMcBar);
         if(tabMcBar)
         {
            if(Boolean(backFunction))
            {
               this.backFunction(tabMcBar.tabbarIndex);
            }
         }
      }
      
      override public function setInitData(param1:Object) : void
      {
         var _loc2_:int = int(param1.paramData || 0);
         if(_loc2_ >= 100)
         {
            _loc2_ -= 100;
         }
         if(tabMcBar)
         {
            tabMcBar.tabbarIndex = _loc2_;
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function update() : void
      {
         pointTicket.text = "" + UserModelManager.getIns().getCurretPlayerInfo().pointTicket;
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
      
      public function hideMainContent() : void
      {
         mainContent.visible = false;
      }
   }
}

