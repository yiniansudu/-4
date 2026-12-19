package modules.task.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import models.vo.module.ItemVoManager;
   import models.vo.module.PrayVo;
   import modules.basic.BasicView;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McNextPrevNumBar;
   
   public class TaskWeatherView extends BasicView
   {
      
      protected var mcNPNBar:McNextPrevNumBar;
      
      protected var onePageNum:int = 2;
      
      protected var vos:Vector.<PrayVo>;
      
      protected var itemViews:Vector.<ItemView>;
      
      public function TaskWeatherView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "task";
         mainPanel = getMovieClip("weather_panel");
         this.addChild(mainPanel);
         vos = ItemVoManager.getIns().prayVos;
         createItemView();
         createPage();
      }
      
      private function createItemView() : void
      {
         var _loc4_:int = 0;
         var _loc3_:MovieClip = null;
         var _loc2_:SimpleButton = null;
         var _loc1_:ItemView = null;
         itemViews = new Vector.<ItemView>();
         _loc4_ = 1;
         while(_loc4_ <= 2)
         {
            _loc3_ = mainPanel["container_" + _loc4_];
            _loc2_ = mainPanel["btn_" + _loc4_];
            _loc1_ = new ItemView(_loc3_,_loc2_);
            _loc1_.newAddEventListener("event-click",onClick);
            itemViews.push(_loc1_);
            _loc4_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function createPage() : void
      {
         var _loc1_:int = 0;
         if(_loc1_ >= 2)
         {
            mcNPNBar = new McNextPrevNumBar();
            mainPanel.addChild(mcNPNBar);
            mcNPNBar.newAddEventListener("change",onNumTabBarHandler);
            _loc1_ = Math.ceil(vos.length / onePageNum);
            mcNPNBar.setData(_loc1_);
            mcNPNBar.createPageBar(480,483);
         }
         else
         {
            onNumTabBarHandler(null);
         }
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:ItemView = null;
         removeData();
         var _loc6_:Array = [];
         var _loc4_:int = 0;
         if(param1)
         {
            _loc4_ = int(param1.data) - 1;
         }
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc3_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc3_ < vos.length)
            {
               _loc6_.push(vos[_loc3_]);
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc2_ = itemViews[_loc5_];
            _loc2_.setData(_loc6_[_loc5_]);
            _loc5_++;
         }
      }
      
      private function removeData() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = itemViews[_loc2_];
            _loc1_.removeData();
            _loc2_++;
         }
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = itemViews[_loc2_];
            _loc1_.checkBtn();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         _loc2_ = 0;
         while(_loc2_ < 2)
         {
            _loc1_ = itemViews[_loc2_];
            _loc1_.removeData();
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         itemViews.length = 0;
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import models.managers.UserModelManager;
import models.vo.module.PrayVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropList;

class ItemView extends BasicView
{
   
   private var container:MovieClip;
   
   private var btn:SimpleButton;
   
   private var url:String;
   
   private var icon:Bitmap;
   
   public var vo:PrayVo;
   
   public function ItemView(param1:MovieClip, param2:SimpleButton)
   {
      super();
      container = param1;
      btn = param2;
      btn.addEventListener("click",onClick);
   }
   
   protected function onClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",vo.propId);
   }
   
   public function removeData() : void
   {
      removeIcon();
      container.visible = false;
      btn.visible = false;
   }
   
   public function setData(param1:PrayVo) : void
   {
      this.vo = param1;
      container.visible = true;
      btn.visible = true;
      url = param1.iconId;
      checkBtn();
      startLoadIcon();
   }
   
   public function checkBtn() : void
   {
      var _loc1_:ItemVo = UserModelManager.getIns().getCurretPlayerInfo().itemsBag.hasItemById(vo.propId);
      if(_loc1_ && Unify.checkRoleLevel(vo.level))
      {
         btn.mouseEnabled = true;
         imageIsGray(btn,false);
      }
      else
      {
         btn.mouseEnabled = false;
         imageIsGray(btn,true);
      }
   }
   
   private function startLoadIcon() : void
   {
      removeIcon();
      if(PropList.dataTask[url] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         icon.x = 194 - icon.width >> 1;
         icon.y = 120 - icon.height >> 1;
         container.addChild(icon);
         AssetManager.getIns().loadAsset(AssetsURL.getTaskUrl(url),"pic",onComplete);
      }
      else
      {
         addIcon();
      }
   }
   
   private function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      PropList.dataTask[url] = _loc2_.bitmap;
      addIcon();
   }
   
   private function addIcon() : void
   {
      removeIcon();
      icon = PropList.getCloneTask(url);
      if(container && icon)
      {
         container.addChild(icon);
      }
   }
   
   private function removeIcon() : void
   {
      if(container && icon)
      {
         if(container.contains(icon))
         {
            container.removeChild(icon);
         }
         icon = null;
      }
   }
   
   override public function dispose() : void
   {
      btn.removeEventListener("click",onClick);
   }
}
