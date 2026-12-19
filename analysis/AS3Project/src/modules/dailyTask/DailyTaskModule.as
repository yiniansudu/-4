package modules.dailyTask
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.DateModelManager;
   import models.vo.module.ItemVoManager;
   import modules.ModuleBasic;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.utils.ModuleRole;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class DailyTaskModule extends ModuleBasic
   {
      
      private var items:Array = [];
      
      private var progress:McProgressBar;
      
      private var tipEvent:TipEvent;
      
      private var role:ModuleRole;
      
      private var txtTime:TextField;
      
      private var txtExp:TextField;
      
      private var mainPanel:MovieClip;
      
      public function DailyTaskModule()
      {
         super();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "dailyTask";
         mainPanel = getMovieClip("mainPanel");
         mainContent = mainPanel;
         this.addChild(mainPanel);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",506);
         this.createItem();
         this.createProgress();
         this.createRole();
         this.createText();
         this.update();
      }
      
      private function createText() : void
      {
         this.txtTime = this.createTextField(342,524,264,25,"center",18);
         var _loc1_:Number = DailyTaskManager.getIns().overTime;
         this.txtTime.text = "活动截止时间：" + DateModelManager.getIns().getFullDateTime(_loc1_);
         this.txtExp = this.createTextField(440,248,72,18,"center",13,16777215,true);
      }
      
      private function createRole() : void
      {
         role = new ModuleRole();
         this.addChild(role);
         role.x = 220;
         role.y = 196;
         var _loc1_:Array = DailyTaskManager.getIns().fashionIds;
         role.addFashion(_loc1_);
      }
      
      private function createItem() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         var _loc2_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTaskReward.xml");
         Unify.arraySortByParam(_loc2_,"id");
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(mainPanel["btn_" + _loc3_]);
            _loc1_.newAddEventListener("event-click",onClick);
            _loc1_.setData(_loc2_[_loc3_]);
            items.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.backFunction(param1.data);
      }
      
      private function createProgress() : void
      {
         progress = this.getMcProgress(mainPanel["progress"]);
         progress.value = 0;
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         progress.value = DailyTaskManager.getIns().expProgress;
         this.txtExp.text = DailyTaskManager.getIns().expString;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         tipEvent.dispose();
         tipEvent = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("event-click",onClick);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         role.removeFromParent(true);
         role = null;
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import models.vo.module.DailyTaskRewardVo;
import modules.basic.BasicView;
import modules.dailyTask.model.DailyTaskManager;
import modules.utils.IconLoad;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class Item extends BasicView
{
   
   private var mcBtn:McButton;
   
   private var getIcon:MovieClip;
   
   private var content:MovieClip;
   
   private var light:MovieClip;
   
   private var vo:DailyTaskRewardVo;
   
   public function Item(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mcBtn = new McButton();
      mcBtn.buttonmc = mainPanel;
      addMcBtnEvent(mcBtn);
      content = mainPanel.content;
      getIcon = mainPanel.getIcon;
      light = mainPanel.light;
      getIcon.visible = light.visible = false;
      mainPanel.addEventListener("mouseOver",onTips);
   }
   
   protected function onTips(param1:MouseEvent) : void
   {
      var _loc3_:Boolean = DailyTaskManager.getIns().exp >= vo.id;
      var _loc2_:String = _loc3_ ? TipsManager.green("已完成") : TipsManager.red("未完成");
      var _loc4_:String = vo.describe.replace("num",_loc2_);
      TipsManager.getIns().showSimple(_loc4_,mainPanel);
   }
   
   public function setData(param1:DailyTaskRewardVo) : void
   {
      this.vo = param1;
      var _loc2_:IconLoad = new IconLoad();
      _loc2_.load(_loc2_.getIconUrlByType("dailyTask",param1.iconId));
      content.addChild(_loc2_);
      this.update();
   }
   
   public function update() : void
   {
      if(DailyTaskManager.getIns().hasProgressReward(vo.id))
      {
         removeMcBtnEvent(mcBtn);
         getIcon.visible = true;
         light.visible = false;
      }
      else if(DailyTaskManager.getIns().exp >= vo.id)
      {
         light.visible = true;
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",vo);
   }
   
   override public function dispose() : void
   {
      this.removeEventListener("mouseOver",onTips);
      removeMcBtnEvent(mcBtn);
      mcBtn.dispose();
      mcBtn = null;
      vo = null;
      super.dispose();
   }
}
