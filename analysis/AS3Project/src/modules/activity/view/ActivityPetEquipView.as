package modules.activity.view
{
   import models.managers.VipModelManager;
   import models.vo.module.ActivityVo;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class ActivityPetEquipView extends ActivityCopyView
   {
      
      private var numPagebar:McTabBar;
      
      private var onePageNum:int = 4;
      
      private var iconBtns:Vector.<IconBtn>;
      
      public function ActivityPetEquipView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "activity";
         mainPanel = getMovieClip("petEquip_activity");
         this.addChild(mainPanel);
      }
      
      override protected function render() : void
      {
      }
      
      public function open() : void
      {
         createIconBtn();
         createNumPageBar();
      }
      
      override public function setData(param1:Object) : void
      {
         vo = ActivityVo(param1);
         open();
      }
      
      private function createIconBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconBtn = null;
         iconBtns = new Vector.<IconBtn>();
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new IconBtn(getMovieClip("btn_edcchild"));
            mainPanel.addChild(_loc1_);
            _loc1_.x = 207 + int(_loc2_ % 2) * (_loc1_.width + 10);
            _loc1_.y = 196 + int(_loc2_ / 2) * (_loc1_.height + 5);
            _loc1_.newAddEventListener("GOTO_COPY",onGotoCopy);
            iconBtns.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onGotoCopy(param1:MoonEvent) : void
      {
         this.newDispatchEvent("GOTO_COPY",{
            "vo":vo,
            "index":param1.data
         });
      }
      
      private function createNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
         var _loc1_:int = Math.ceil(vo.dungeonIcons.length / onePageNum);
         numPagebar = getNumMcTabBar(480,460,_loc1_);
         numPagebar.tabbarIndex = 0;
         mainPanel.addChild(numPagebar);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:IconBtn = null;
         removeIconBtn();
         var _loc6_:Array = [];
         var _loc4_:int = numPagebar.tabbarIndex;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            _loc2_ = _loc5_ + _loc4_ * onePageNum;
            if(_loc2_ < vo.dungeonIcons.length)
            {
               _loc6_.push({
                  "vo":vo,
                  "index":_loc2_
               });
            }
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc3_ = iconBtns[_loc5_];
            if(vo.id == 8)
            {
               if(_loc5_ == 5)
               {
                  if(VipModelManager.getIns().vipVo.luoxuanyincang == 1)
                  {
                     _loc3_.addData(_loc6_[_loc5_]);
                  }
               }
               else
               {
                  _loc3_.addData(_loc6_[_loc5_]);
               }
            }
            else
            {
               _loc3_.addData(_loc6_[_loc5_]);
            }
            _loc5_++;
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
         mainPanel.visible = param1;
      }
      
      override public function dispose() : void
      {
         if(iconBtns)
         {
            removeIconBtn();
            iconBtns = null;
         }
         super.dispose();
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
   
   private var index:int;
   
   public function IconBtn(param1:MovieClip)
   {
      super();
      mcButton = new McButton();
      mcButton.buttonmc = param1;
      container = param1.container;
      this.addChild(param1);
   }
   
   public function addData(param1:Object) : void
   {
      this.visible = true;
      index = param1.index;
      vo = param1.vo;
      mcButton.isButtonModel = true;
      mcButton.addEvent();
      mcButton.newAddEventListener("event-up",onMouseUp);
      url = vo.dungeonIcons[index];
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
      this.newDispatchEvent("GOTO_COPY",index);
   }
   
   private function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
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
      this.visible = false;
      if(icon && container.contains(icon))
      {
         container.removeChild(icon);
         icon = null;
      }
      mcButton.isButtonModel = false;
      mcButton.removeEvent();
      mcButton.newRemoveEventListener("event-up",onMouseUp);
      vo = null;
   }
   
   override public function dispose() : void
   {
      removeData();
      mcButton.dispose();
      mcButton = null;
   }
}
