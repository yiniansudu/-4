package modules.vip2
{
   import com.greensock.TweenMax;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import models.managers.VipModelManager;
   import modules.ModuleBasic;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   import org.moon.sun.McTabBar;
   
   public class Vip2Module extends ModuleBasic
   {
      
      private var tabbar:McTabBar = new McTabBar();
      
      private var itemTabbar:McTabBar = new McTabBar();
      
      private var vipCon:MovieClip;
      
      private var mcProgress:McProgressBar;
      
      private var txt_exp:TextField;
      
      private var level:int = 0;
      
      private var items:Array = [];
      
      private var vipTitleIcon:MovieClip;
      
      private var tip:TipEvent;
      
      public function Vip2Module()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
         tabbar.tabbarIndex = level >= 6 ? 1 : 0;
      }
      
      override public function initialization() : void
      {
         this.moduleName = "vip2";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         this.initVip();
         vipCon = this.getMc("vipCon");
         this.createItem();
         tabbar = this.getMcTabBar(["btn_up","btn_down"],mainContent);
         tip = new TipEvent(mainContent);
         tip.addRectEvent("vip",new Rectangle(165,63,442,70),475);
      }
      
      private function initVip() : void
      {
         vipTitleIcon = this.getMc("vipTitleIcon");
         vipTitleIcon.stop();
         vipTitleIcon.gotoAndStop(VipModelManager.getIns().vipVo.id);
         txt_exp = CreateComponent.createTextField(350,102,197,23,"center",16);
         mainContent.addChild(txt_exp);
         mcProgress = getMcProgress(mainContent["mcProgress"]);
         if(VipModelManager.getIns().vipVo.vipExp == -1)
         {
            txt_exp.text = VipModelManager.getIns().vipExp + "/" + VipModelManager.getIns().vipExp;
            mcProgress.value = 1;
         }
         else
         {
            txt_exp.text = VipModelManager.getIns().vipExp + "/" + VipModelManager.getIns().vipVo.vipExp;
            mcProgress.value = VipModelManager.getIns().vipExp / VipModelManager.getIns().vipVo.vipExp;
         }
         level = VipModelManager.getIns().vipVo.id;
      }
      
      private function createItem() : void
      {
         var _loc6_:int = 0;
         var _loc4_:MovieClip = null;
         var _loc1_:Sprite = null;
         var _loc3_:MovieClip = null;
         var _loc2_:McButton = null;
         var _loc5_:int = VipModelManager.getIns().vipVos.length - 1;
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = this.getMovieClip("btn_vip");
            _loc1_ = Unify.redPoint(10,10);
            _loc4_.addChild(_loc1_);
            _loc4_.icon.gotoAndStop(_loc6_ + 1);
            vipCon.addChild(_loc4_);
            items.push(_loc4_);
            _loc6_++;
         }
         Unify.displayRank(items,1,6,6,0,0);
         _loc6_ = 0;
         while(_loc6_ < items.length)
         {
            _loc3_ = items[_loc6_];
            _loc2_ = new McButton();
            _loc2_.buttonmc = _loc3_;
            itemTabbar.addMcItem(_loc2_);
            _loc6_++;
         }
         itemTabbar.newAddEventListener("change",onTabbarChange);
         itemTabbar.tabbarIndex = level - 1;
         this.updateRed();
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         var _loc3_:McTabBar = param1.currentTarget as McTabBar;
         var _loc2_:int = _loc3_.tabbarIndex;
         if(_loc3_ == tabbar)
         {
            _loc4_ = 170;
            if(_loc2_ === 1)
            {
               _loc4_ -= 301;
            }
            TweenMax.to(vipCon,0.2,{"y":_loc4_});
         }
         else
         {
            sendItemTabbar();
         }
      }
      
      public function sendItemTabbar() : void
      {
         this.newDispatchEvent("change",itemTabbar.tabbarIndex);
      }
      
      public function updateRed() : void
      {
         var _loc3_:int = 0;
         var _loc2_:MovieClip = null;
         var _loc1_:Sprite = null;
         _loc3_ = 0;
         while(_loc3_ < items.length)
         {
            _loc2_ = items[_loc3_];
            _loc1_ = _loc2_.getChildByName("redPoint") as Sprite;
            _loc1_.visible = false;
            if(VipModelManager.getIns().vipRewardCanGet(_loc3_ + 1))
            {
               _loc1_.visible = true;
            }
            _loc3_++;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

