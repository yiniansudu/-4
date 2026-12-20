package modules.activity
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   import models.configs.CommonConfig;
   import models.vo.module.ActivityVo;
   import modules.ModuleBasic;
   import modules.activity.model.ActivityModelManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class ActivityModule extends ModuleBasic
   {
      
      private var numPagebar:McNextPrevNumBar;
      
      private var onePageNum:int = 6;
      
      private var iconBtns:Vector.<IconBtn>;

      private var currentPage:int;
      private var visibleActivities:Vector.<ActivityVo>;
      private var pageStatus:TextField;
      
      public function ActivityModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "activity";
         mainContent = getMovieClip("main_panel");
         var _loc1_:MovieClip = mainContent["background"];
         _loc1_.gotoAndStop(CommonConfig.mallBg);
         this.addChild(mainContent);
         var _loc2_:SimpleButton = mainContent["btn_close"];
         _loc2_.x = 773;
         _loc2_.y = 112;
         if(CommonConfig.mallBg == 4)
         {
            _loc2_.x = 768;
            _loc2_.y = 84;
         }
      }
      
      public function open() : void
      {
         visibleActivities = ActivityModelManager.getIns().getActivityVos();
         createIconBtn();
         createNumPageBar();
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createIconBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconBtn = null;
         iconBtns = new Vector.<IconBtn>();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new IconBtn(getMovieClip("min_activity"));
            mainContent.addChild(_loc1_);
            _loc1_.x = 155 + int(_loc2_ % 3) * (_loc1_.width + 5);
            _loc1_.y = 176 + int(_loc2_ / 3) * (_loc1_.height + 5);
            _loc1_.newAddEventListener("OPEN_ACTIVITY_CHILD",onOpenActivity);
            iconBtns.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onOpenActivity(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(visibleActivities.length / onePageNum);
         currentPage = 0;
         if(!pageStatus)
         {
            pageStatus = CreateComponent.createTextField(605,487,142,24,"left",14,0xFFE7B0);
            pageStatus.name = "activity_page_status";
            pageStatus.mouseEnabled = false;
            mainContent.addChild(pageStatus);
         }
         if(_loc1_ > 1)
         {
            numPagebar = new McNextPrevNumBar();
            numPagebar.setPageNum(Math.min(5,_loc1_));
            numPagebar.setData(_loc1_);
            numPagebar.newAddEventListener("change",onNumTabBarHandler);
            numPagebar.createPageBar(480,485);
            mainContent.addChild(numPagebar);
         }
         onNumTabBarHandler(null);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:IconBtn = null;
         if(param1)
         {
            currentPage = int(param1.data) - 1;
         }
         removeIconBtn();
         var _loc7_:Array = [];
         var _loc5_:int = currentPage;
         var _loc4_:Vector.<ActivityVo> = visibleActivities;
         var pages:int = Math.ceil(visibleActivities.length / onePageNum);
         pageStatus.text = pages ? (currentPage + 1) + " / " + pages + " 页 · " + visibleActivities.length + " 项" : "暂无符合条件的活动";
         _loc6_ = 0;
         while(_loc6_ < onePageNum)
         {
            _loc2_ = _loc6_ + _loc5_ * onePageNum;
            if(_loc2_ < _loc4_.length)
            {
               _loc7_.push(_loc4_[_loc2_]);
            }
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < _loc7_.length)
         {
            _loc3_ = iconBtns[_loc6_];
            _loc3_.addData(_loc7_[_loc6_]);
            _loc6_++;
         }
      }
      
      private function removeIconBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconBtn = null;
         _loc2_ = 0;
         while(_loc2_ < iconBtns.length)
         {
            _loc1_ = iconBtns[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
      
      public function set viewvisible(param1:Boolean) : void
      {
         mainContent.visible = param1;
      }
      
      override public function destroy() : void
      {
         if(iconBtns)
         {
            removeIconBtn();
            iconBtns = null;
         }
         super.destroy();
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import models.vo.module.ActivityVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.prop.PropList;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class IconBtn extends BasicView
{
   
   private var vo:ActivityVo;
   
   private var mcButton:McButton;
   
   private var icon:Bitmap;
   
   private var url:String;
   
   private var container:MovieClip;
   
   public function IconBtn(param1:MovieClip)
   {
      super();
      mcButton = new McButton();
      mcButton.buttonmc = param1;
      container = param1.container;
      this.addChild(param1);
   }
   
   public function addData(param1:ActivityVo) : void
   {
      this.vo = param1;
      this.visible = true;
      mcButton.isButtonModel = true;
      mcButton.addEvent();
      mcButton.newAddEventListener("event-up",onMouseUp);
      url = param1.icon;
      if(PropList.dataActivity[url] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         container.addChild(icon);
         icon.x = mcButton.buttonmc.width - icon.width >> 1;
         icon.y = mcButton.buttonmc.height - icon.height >> 1;
         AssetManager.getIns().loadAsset(AssetsURL.getActivity(url),"pic",onComplete);
      }
      else
      {
         addIcon();
      }
   }
   
   private function onMouseUp(param1:MoonEvent) : void
   {
      this.newDispatchEvent("OPEN_ACTIVITY_CHILD",vo);
   }
   
   private function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      if(!vo || _loc2_.url != AssetsURL.getActivity(url) || !_loc2_.bitmap)
      {
         return;
      }
      PropList.dataActivity[url] = _loc2_.bitmap;
      addIcon();
   }
   
   private function addIcon() : void
   {
      if(icon)
      {
         if(container.contains(icon))
         {
            container.removeChild(icon);
         }
         icon = null;
      }
      icon = PropList.getCloneActivity(url);
      container.addChild(icon);
   }
   
   public function removeData() : void
   {
      if(icon && container.contains(icon))
      {
         container.removeChild(icon);
         icon = null;
      }
      mcButton.isButtonModel = false;
      mcButton.removeEvent();
      mcButton.newRemoveEventListener("event-up",onMouseUp);
      vo = null;
      this.visible = false;
   }
   
   override public function dispose() : void
   {
      removeData();
      mcButton.dispose();
      mcButton = null;
   }
}
