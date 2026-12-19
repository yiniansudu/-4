package modules.dailyTask.view
{
   import models.vo.module.DailyTaskVo;
   import models.vo.module.ItemVoManager;
   import modules.basic.BasicView;
   import modules.dailyTask.model.DailyTaskDataVo;
   import modules.dailyTask.model.DailyTaskManager;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class DTItemView extends BasicView
   {
      
      protected var items:Array = [];
      
      public function DTItemView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         _loc2_ = 0;
         while(_loc2_ < 3)
         {
            _loc1_ = new Item(this.moduleName);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         Unify.displayRank(items,3,5,5,78,358);
         this.setData();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function setData() : void
      {
         var _loc3_:Item = null;
         var _loc5_:int = 0;
         var _loc2_:DailyTaskVo = null;
         var _loc1_:DailyTaskDataVo = null;
         var _loc4_:Array = ItemVoManager.getIns().getConfigVosByKey("DailyTask.xml");
         Unify.arraySortByParam(_loc4_,"id");
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc5_];
            _loc1_ = DailyTaskManager.getIns().getDailyData(_loc2_.id);
            if(_loc1_)
            {
               _loc3_ = items[_loc5_];
               _loc3_.setConfig(_loc2_);
               _loc3_.setTask(_loc1_);
            }
            _loc5_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.managers.DateModelManager;
import models.vo.module.DailyTaskVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import modules.basic.BasicView;
import modules.dailyTask.model.DailyTaskDataVo;
import modules.utils.IconLoad;
import modules.utils.time.TimeAbstract;
import org.moon.event.MoonEvent;
import org.moon.sun.McMoreButton;

class Item extends BasicView
{
   
   private var mcBtn:McMoreButton;
   
   private var configVo:DailyTaskVo;
   
   private var taskVo:DailyTaskDataVo;
   
   private var txtTitle:TextField;
   
   private var txtContent:TextField;
   
   private var txtProgress:TextField;
   
   private var count:int;
   
   private var timer:TimeAbstract;
   
   public function Item(param1:String)
   {
      this.moduleName = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      mainPanel = addMovieClipAt("itemPanel");
      mcBtn = this.createMcMoreButton("btn",null,null);
      txtTitle = this.createTextField(87,15,202,32,"left",18);
      txtContent = this.createTextField(87,58,202,32,"left",18);
      txtProgress = this.createTextField(174,58,65,25,"center",18);
   }
   
   public function setConfig(param1:DailyTaskVo) : void
   {
      this.configVo = param1;
      this.loadIcon();
      var _loc2_:String = "进度+num     ";
      var _loc3_:RewardVo = ItemVoManager.getIns().getConfigVoById(configVo.rewardId,"Reward.xml") as RewardVo;
      if(configVo.id == 9700001)
      {
         txtProgress.text = "1/1";
      }
      txtTitle.text = configVo.describe;
      txtContent.text = ItemVoManager.getIns().getContentAndReplaces(_loc2_,[_loc3_.progress]);
   }
   
   public function setTask(param1:DailyTaskDataVo) : void
   {
      var _loc2_:Number = NaN;
      this.taskVo = param1;
      this.mcBtn.currentPage = 1;
      var _loc3_:* = taskVo.status;
      if(2 === _loc3_)
      {
         this.setGetReward();
      }
      count = this.taskVo.progress;
      if(this.taskVo.taskId == 9700002)
      {
         _loc2_ = DateModelManager.getIns().onLineTime;
         count += _loc2_;
         count /= 60;
         count = count > 30 ? 30 : count;
      }
      txtProgress.text = count + "/" + configVo.targetNum.split(";")[0];
      if(this.taskVo.taskId == 9700001)
      {
         txtProgress.text = "1/1";
      }
      this.setGetButton();
   }
   
   private function setGetButton() : void
   {
      if(taskVo.status == 2)
      {
         this.setGetReward();
      }
   }
   
   private function setGetReward() : void
   {
      this.mcBtn.removeEvent();
      this.mcBtn.isButtonModel = false;
      this.mcBtn.buttonmc.gotoAndStop(this.mcBtn.buttonmc.totalFrames);
   }
   
   private function loadIcon() : void
   {
      var _loc1_:IconLoad = new IconLoad();
      _loc1_.load(_loc1_.getIconUrlByType("dailyTask",configVo.iconId));
      _loc1_.x = 6;
      _loc1_.y = 10;
      this.addChild(_loc1_);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:Array = null;
      if(configVo.id == 9700002)
      {
         _loc2_ = txtProgress.text.split("/");
         if(_loc2_[0] != _loc2_[1])
         {
            alert(507,"时间未到");
            return;
         }
      }
      else if(configVo.id == 9700003)
      {
         if(taskVo.status == 0)
         {
            alert(508,"通关主线");
            return;
         }
      }
      this.newDispatchEvent("event-click",{
         "page":this.mcBtn.currentPage,
         "vo":configVo
      });
   }
   
   override public function dispose() : void
   {
      if(mcBtn)
      {
         mcBtn.dispose();
         mcBtn = null;
      }
      super.dispose();
   }
}
