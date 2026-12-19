package modules.timeBoat.view
{
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.managers.DateModelManager;
   import models.vo.module.TimeRepeatVo;
   import modules.basic.BasicViewNumPage;
   import modules.timeBoat.model.TimeBoatModelManager;
   import modules.utils.CreateComponent;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   
   public class TimeRepeatView extends BasicViewNumPage
   {
      
      private var items:Vector.<RepeatItem> = new Vector.<RepeatItem>();
      
      private var txt:TextField;
      
      private var week:Array = CommonConfig.timeWeekReset.split(";");
      
      public function TimeRepeatView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc1_:RepeatItem = null;
         this.moduleName = "timeBoat";
         mainPanel = getMovieClip("timeRepeat");
         this.addChild(mainPanel);
         var _loc2_:Vector.<TimeRepeatVo> = TimeBoatModelManager.getIns().timeRepeatVos;
         onePageNum = 7;
         _loc3_ = 0;
         while(_loc3_ < onePageNum)
         {
            if(_loc3_ < _loc2_.length)
            {
               _loc1_ = new RepeatItem();
               _loc1_.setData(_loc2_[_loc3_]);
               _loc1_.x = 245;
               _loc1_.y = 127 + 48 * _loc3_;
               _loc1_.btn.addEventListener("click",onClick);
               this.addChild(_loc1_);
               items.push(_loc1_);
            }
            _loc3_++;
         }
         txt = CreateComponent.createTextField(254,502,390,25,"left",18);
         this.addChild(txt);
         createNumPageBar(_loc2_.length,470,466);
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc5_:int = 0;
         var _loc3_:RepeatItem = null;
         var _loc2_:int = 0;
         var _loc4_:Vector.<TimeRepeatVo> = TimeBoatModelManager.getIns().timeRepeatVos;
         _loc5_ = 0;
         while(_loc5_ < onePageNum)
         {
            if(_loc5_ < _loc4_.length)
            {
               _loc3_ = items[_loc5_];
               _loc3_.visible = false;
               _loc2_ = _loc5_ + param1 * onePageNum;
               if(_loc2_ < _loc4_.length)
               {
                  _loc3_.setData(_loc4_[_loc2_]);
                  _loc3_.visible = true;
               }
            }
            _loc5_++;
         }
         if(isCan)
         {
            updateItem();
         }
      }
      
      private function get isCan() : Boolean
      {
         var _loc2_:int = DateModelManager.getIns().getServeDate().day;
         return week.indexOf(_loc2_.toString()) != -1;
      }
      
      private function get weekStr() : String
      {
         var _loc2_:Array = ["周日","周一","周二","周三","周四","周五","周六"];
         var _loc1_:String = "";
         for each(var _loc3_:String in week)
         {
            _loc1_ += _loc2_[int(_loc3_)];
         }
         return _loc1_;
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc2_:RepeatItem = null;
         var _loc3_:Array = TimeBoatModelManager.getIns().timeBoatVo.returnTimeList;
         var _loc1_:int = CommonConfig.timeRepeatNum - _loc3_.length;
         if(isCan)
         {
            txt.text = "今天剩余重置次数：" + _loc1_;
         }
         else
         {
            txt.text = "每" + weekStr + "可使用" + CommonConfig.timeRepeatNum + "次重置次数";
         }
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc2_ = items[_loc4_];
            if(!isCan)
            {
               _loc2_.noGetGift();
            }
            _loc4_++;
         }
         if(isCan)
         {
            updateItem();
         }
      }
      
      private function updateItem() : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = 0;
         var _loc1_:RepeatItem = null;
         var _loc3_:int = 0;
         if(TimeBoatModelManager.getIns().timeBoatVo)
         {
            _loc2_ = TimeBoatModelManager.getIns().timeBoatVo.returnTimeList;
            _loc4_ = 0;
            while(_loc4_ < items.length)
            {
               _loc1_ = items[_loc4_];
               _loc1_.iconMc.visible = false;
               _loc1_.btn.visible = true;
               _loc3_ = 0;
               while(_loc3_ < _loc2_.length)
               {
                  if(_loc1_.data.id == _loc2_[_loc3_])
                  {
                     _loc1_.iconMc.visible = true;
                     _loc1_.btn.visible = false;
                  }
                  _loc3_++;
               }
               _loc4_++;
            }
         }
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var e:MouseEvent = param1;
         var item:RepeatItem = e.currentTarget.parent.parent as RepeatItem;
         var warnBar:WarnBar = CreateComponent.createWarnBar(item.data.describe);
         warnBar.newAddEventListener("sure",(function():*
         {
            var onWarn:Function;
            return onWarn = function(param1:MoonEvent):void
            {
               newDispatchEvent("RESET_TIME",{"id":item.data.id});
            };
         })());
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import flash.display.SimpleButton;
import models.vo.module.TimeRepeatVo;
import modules.basic.BasicView;
import modules.utils.MaterialManager;

class RepeatItem extends BasicView
{
   
   private var icon:Bitmap;
   
   private var url:String;
   
   public var iconMc:MovieClip;
   
   public var btn:SimpleButton;
   
   public var data:TimeRepeatVo;
   
   public function RepeatItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "timeBoat";
      mainPanel = getMovieClip("repeatItem");
      iconMc = mainPanel.icon;
      btn = mainPanel.btn_cz;
      iconMc.visible = false;
      this.addChild(mainPanel);
   }
   
   public function noGetGift() : void
   {
      btn.mouseEnabled = false;
      imageIsGray(btn,true);
   }
   
   public function setData(param1:TimeRepeatVo) : void
   {
      data = param1;
      url = param1.iconId;
      startLoadIcon();
   }
   
   protected function startLoadIcon() : void
   {
      removeIcon();
      icon = MaterialManager.getIns().getBitmap("load_prop_icon");
      this.addChild(icon);
      setIcon();
      AssetManager.getIns().loadAsset(AssetsURL.getTimeBoatUrl(url),"pic",onComplete);
   }
   
   protected function onComplete(... rest) : void
   {
      var _loc2_:AssetItem = rest[0];
      removeIcon();
      icon = _loc2_.bitmap;
      this.addChild(icon);
      setIcon();
   }
   
   protected function removeIcon() : void
   {
      if(icon)
      {
         if(this.contains(icon))
         {
            this.removeChild(icon);
         }
         icon = null;
      }
   }
   
   protected function setIcon() : void
   {
      icon.x = 14;
      icon.y = 3;
   }
   
   override public function dispose() : void
   {
      super.dispose();
   }
}
