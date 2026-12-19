package modules.fishing
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.managers.EveryWeekManager;
   import modules.BasicModule;
   import modules.fishing.model.FishingProxy;
   import modules.utils.Unify;
   import org.moon.TipsManager;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McProgressBar;
   
   public class FishingModule extends BasicModule
   {
      
      protected var txt1:TextField;
      
      protected var txt2:TextField;
      
      protected var txt3:TextField;
      
      protected var progress:McProgressBar;
      
      protected var items:Array = [];
      
      protected var allNum:int = 6;
      
      protected var progressValue:int = 0;
      
      protected var btnIcons:Array = [];
      
      public function FishingModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("main_panel");
         super.render();
         progress = this.getMcProgress(this.getMc("progress"));
         this.updateProgress();
         this.initItem();
         this.initText();
         this.initRewardIcon();
         this.update();
      }
      
      private function initText() : void
      {
         txt1 = this.createTextField(615,430,30,25,"center",18);
         txt2 = this.createTextField(700,430,30,25,"center",18);
         txt3 = this.createTextField(770,430,30,25,"center",18);
         this.createtTitleTextMultiline(224,430,320,80,"",308,18,16777215,true);
         this.createTitleText(353,500,60,Unify.getEndTimeById(FishingProxy.config.activeId,false),0,"center",18,16777215,true);
      }
      
      private function initItem() : void
      {
         var _loc3_:int = 0;
         var _loc2_:TaskItem = null;
         var _loc1_:Array = FishingProxy.task;
         _loc3_ = 0;
         while(_loc3_ < allNum)
         {
            _loc2_ = new TaskItem(this.moduleName);
            this.addChild(_loc2_);
            _loc2_.newAddEventListener("event-click",onSend);
            _loc2_.setData(_loc1_[_loc3_]);
            items.push(_loc2_);
            _loc3_++;
         }
         Unify.displayRank(items,allNum,-3,0,78,75);
      }
      
      private function initRewardIcon() : void
      {
         var _loc10_:int = 0;
         var _loc8_:String = null;
         var _loc1_:Number = NaN;
         var _loc6_:String = null;
         var _loc4_:McButton = null;
         var _loc3_:MovieClip = null;
         var _loc7_:Object = JSON.parse(FishingProxy.config.fishProgress);
         var _loc5_:Object = JSON.parse(FishingProxy.config.fishProgressNum);
         var _loc11_:Number = progress.progressmc.x;
         var _loc9_:Number = progress.progressmc.y;
         var _loc2_:Number = 673 / allNum;
         _loc10_ = 1;
         while(_loc10_ <= allNum)
         {
            _loc8_ = String(_loc10_);
            _loc1_ = Number(_loc7_[_loc8_]);
            if(_loc1_ > 0)
            {
               _loc6_ = String(_loc1_);
               _loc4_ = this.createMcButton(null,null,_loc6_);
               _loc4_.newAddEventListener("event-over",onMouseOver);
               _loc4_.name = _loc8_;
               _loc3_ = _loc4_.buttonmc;
               this.addChild(_loc3_);
               _loc3_.addChild(this.createTitleText(10,10,10,_loc5_[_loc8_],0,"center",16,16777215,true));
               _loc3_.y = _loc9_ + 25;
               _loc3_.x = _loc11_ + _loc2_ * _loc10_ - 30;
               btnIcons.push(_loc4_);
            }
            _loc10_++;
         }
      }
      
      protected function onMouseOver(param1:MoonEvent) : void
      {
         var _loc4_:McButton = param1.currentTarget as McButton;
         var _loc6_:int = Number(_loc4_.name);
         var _loc5_:String = TipsManager.red("未完成");
         var _loc3_:Object = EveryWeekManager.getIns().fishProgressReward;
         if(_loc3_[String(_loc6_)])
         {
            _loc5_ = TipsManager.green("已领取");
         }
         else if(progressValue >= _loc6_)
         {
            _loc5_ = TipsManager.green("已完成");
         }
         var _loc2_:String = TipsManager.white("领取条件：\n进度达到" + _loc6_ + "（" + _loc5_ + "）");
         TipsManager.getIns().showSimple(_loc2_,_loc4_.buttonmc);
      }
      
      public function update() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:TaskItem = null;
         var _loc3_:Array = FishingProxy.config.hookId.split(";");
         var _loc1_:Array = [txt1,txt2,txt3];
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc2_ = Unify.getItemNumById(_loc3_[_loc5_]);
            _loc1_[_loc5_].text = String(_loc2_);
            _loc5_++;
         }
         _loc5_ = 0;
         while(_loc5_ < allNum)
         {
            _loc4_ = items[_loc5_];
            _loc4_.update();
            _loc5_++;
         }
         updateProgress();
         updateBtnIcon();
      }
      
      protected function updateBtnIcon() : void
      {
         var _loc5_:int = 0;
         var _loc2_:McButton = null;
         var _loc3_:MovieClip = null;
         var _loc4_:MovieClip = null;
         var _loc1_:Object = EveryWeekManager.getIns().fishProgressReward;
         _loc5_ = 0;
         while(_loc5_ < btnIcons.length)
         {
            _loc2_ = btnIcons[_loc5_];
            _loc3_ = _loc2_.buttonmc.light;
            _loc4_ = _loc2_.buttonmc.getIcon;
            _loc3_.visible = _loc4_.visible = false;
            if(_loc1_[_loc2_.name])
            {
               _loc4_.visible = true;
            }
            else
            {
               _loc3_.visible = progressValue >= Number(_loc2_.name);
            }
            _loc5_++;
         }
      }
      
      public function updateProgress() : void
      {
         progressValue = EveryWeekManager.getIns().fishProgress;
         var _loc1_:int = progressValue + 1;
         progress.value = _loc1_ / (allNum + 1);
      }
      
      protected function onSend(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data,"1");
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         var _loc2_:McButton = param1.currentTarget as McButton;
         this.newDispatchEvent("event-click",{"progress":_loc2_.name},"2");
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

import flash.text.TextField;
import models.managers.ActivityTaskManager;
import models.vo.module.ActivityTaskDataVo;
import models.vo.module.ActivityTaskVo;
import modules.basic.BasicView;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class TaskItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtProgress:TextField;
   
   private var vo:ActivityTaskVo;
   
   private var mcBtn:McButton;
   
   public function TaskItem(param1:String)
   {
      super();
      this.moduleName = param1;
      this.mainPanel = this.addMovieClip("taskItem");
      mcBtn = this.createMcButton("btn");
      txtName = this.createtTitleTextMultiline(12,18,112,90,"",0,20,2767711);
      txtProgress = this.createTextField(19,107,93,25,"center",18,16772562,true,2767711);
      this.createTitleText(19,130,94,"进度+1",0,"center",18,2767711);
   }
   
   public function setData(param1:Object) : void
   {
      if(param1)
      {
         this.vo = ActivityTaskVo(param1);
         txtName.htmlText = TipsManager.align(param1.name);
         txtProgress.text = "0/1";
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("event-click",{"id":vo.id});
   }
   
   public function update() : void
   {
      var _loc1_:ActivityTaskDataVo = null;
      if(vo)
      {
         _loc1_ = ActivityTaskManager.getIns().getTaskDataVo(vo.id);
         if(_loc1_)
         {
            txtProgress.text = _loc1_.getShowProgress(vo);
            mcBtn.removeEvent();
            if(_loc1_.isComplete)
            {
               mcBtn.buttonmc.gotoAndStop(mcBtn.buttonmc.totalFrames);
            }
            else
            {
               mcBtn.addEvent();
               mcBtn.buttonIsEnabled(_loc1_.canGetReward);
            }
         }
      }
   }
}
