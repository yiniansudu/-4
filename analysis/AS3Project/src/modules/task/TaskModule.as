package modules.task
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.NewGuidManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.TaskVo;
   import modules.ModuleBasic;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class TaskModule extends ModuleBasic
   {
      
      private var tabbar:McTabBar;
      
      private var numPagebar:McTabBar;
      
      private var onePageNum:int = 8;
      
      private var iconBtns:Vector.<IconBtn>;
      
      private var taskVos:Vector.<TaskVo>;
      
      private var titleTxt:TextField;
      
      private var noWanted:MovieClip;
      
      private var currentIconBtn:IconBtn;
      
      private var dayTasksNum:int;
      
      public function TaskModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "task";
         mainContent = getMovieClip("main_panel");
         noWanted = getMovieClip("noWanted");
         titleTxt = CreateComponent.createTextField(169,150,224,25,"left",16,0,false);
         mainContent.addChild(titleTxt);
         titleTxt.text = "  \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n 完成主线任务，获得高额奖励";
      }
      
      public function open() : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         this.addChild(mainContent);
         while(_loc5_ < 3)
         {
            MovieClip(mainContent["btn_" + _loc5_]).stop();
            _loc5_++;
         }
         mainContent["btn_xs"].visible = false;
         mainContent["btn_rc"].visible = false;
         mainContent["btn_zhixian"].visible = false;
         var _loc1_:int = int(mainContent["btn_zx"].x);
         var _loc2_:Array = new Array("btn_zx");
         if(UserModelManager.getIns().playerUserVo1.level >= CommonConfig.wantedAcceptLevel)
         {
            _loc2_.push("btn_xs");
         }
         var _loc3_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(2002);
         if(_loc3_.passNum > 0 && TaskModelManager.getIns().getDayTaskVos().length > 0)
         {
            _loc2_.push("btn_rc");
         }
         _loc2_.push("btn_zhixian");
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            mainContent[_loc2_[_loc4_]].x = _loc1_ + mainContent[_loc2_[_loc4_]].width * _loc4_;
            mainContent[_loc2_[_loc4_]].visible = true;
            _loc4_++;
         }
         tabbar = getMcTabBar(_loc2_,mainContent);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         var _loc2_:String = null;
         if(tabbar)
         {
            removeIconBtns();
            removeNoWanted();
            this.backFunction(null);
            _loc2_ = tabbar.getMcButtonByIndex(tabbar.tabbarIndex).buttonmc.name;
            if(_loc2_ == "btn_zx")
            {
               showMainTask();
               titleTxt.text = "  \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n 完成主线任务，获得高额奖励";
            }
            else if(_loc2_ == "btn_rc")
            {
               showMainTask(TaskModelManager.getIns().getDayTaskVos());
               updateDayText();
            }
            else if(_loc2_ == "btn_xs")
            {
               showMainTask(TaskModelManager.getIns().getWantedTaskVos());
               titleTxt.text = "  \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n 完成悬赏任务，获得高额奖励";
               checkHasWanted();
            }
            else if(_loc2_ == "btn_zhixian")
            {
               showMainTask(TaskModelManager.getIns().getBranchTaskVos());
               titleTxt.text = "  \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n 完成支线任务，获得高额奖励";
            }
         }
      }
      
      private function removeNoWanted() : void
      {
         if(noWanted && this.contains(noWanted))
         {
            this.removeChild(noWanted);
         }
      }
      
      private function removeIconBtns() : void
      {
         var _loc1_:IconBtn = null;
         var _loc2_:int = 0;
         if(iconBtns)
         {
            _loc2_ = 0;
            while(_loc2_ < iconBtns.length)
            {
               _loc1_ = iconBtns[_loc2_];
               _loc1_.newRemoveEventListener("UPDATE_TASK_CHILD",openTask);
               _loc1_.removeFromParent(true);
               _loc1_ = null;
               _loc2_++;
            }
            iconBtns.length = 0;
            iconBtns = null;
         }
      }
      
      public function checkHasWanted() : void
      {
         if(TaskModelManager.getIns().getWantedTaskVos().length == 0)
         {
            this.addChild(noWanted);
            noWanted.x = 159;
            noWanted.y = 143;
         }
      }
      
      public function showMainTask(param1:Vector.<TaskVo> = null) : void
      {
         var _loc2_:IconBtn = null;
         var _loc3_:int = 0;
         removeIconBtns();
         if(param1 == null)
         {
            taskVos = TaskModelManager.getIns().getMainTaskVos();
         }
         else
         {
            taskVos = param1;
         }
         iconBtns = new Vector.<IconBtn>();
         _loc3_ = 0;
         while(_loc3_ < taskVos.length)
         {
            if(_loc3_ < onePageNum)
            {
               _loc2_ = new IconBtn(getMovieClip("btn_task"));
               _loc2_.index = _loc3_ + 1;
               _loc2_.addData(taskVos[_loc3_]);
               _loc2_.newAddEventListener("UPDATE_TASK_CHILD",openTask);
               this.addChild(_loc2_);
               _loc2_.x = 168;
               _loc2_.y = 179 + _loc3_ * (_loc2_.height + 5);
               iconBtns.push(_loc2_);
            }
            _loc3_++;
         }
         this.removeNumPageBar();
         if(iconBtns.length > 0)
         {
            createNumPageBar();
            iconBtns[0].releaseEvent();
         }
      }
      
      public function updateIconBtn(param1:int) : void
      {
         currentIconBtn.updateState(param1);
      }
      
      public function updateDayText() : void
      {
         var _loc1_:int = Unify.vo(Unify.currPlayer.p1.level,"LevelEquity.xml").dailyTaskNum + VipModelManager.getIns().vipVo.dailyTaskNum;
         dayTasksNum = _loc1_ - Unify.currPlayer.taskListVo.dailyTasksNum;
         titleTxt.text = "  \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n 日常任务可接次数：" + dayTasksNum;
      }
      
      private function openTask(param1:MoonEvent) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < iconBtns.length)
         {
            iconBtns[_loc2_].removeEvent();
            iconBtns[_loc2_].addEvent();
            _loc2_++;
         }
         currentIconBtn = param1.currentTarget as IconBtn;
         currentIconBtn.removeEvent();
         if(Boolean(this.backFunction))
         {
            this.backFunction(param1.data);
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function removeNumPageBar() : void
      {
         if(numPagebar)
         {
            numPagebar.newRemoveEventListener("change",onNumTabBarHandler);
            numPagebar.removeFromParent(true);
            numPagebar = null;
         }
      }
      
      private function createNumPageBar() : void
      {
         this.removeNumPageBar();
         var _loc1_:int = Math.ceil(taskVos.length / onePageNum);
         numPagebar = getNumMcTabBar(275,490,_loc1_);
         numPagebar.tabbarIndex = 0;
         mainContent.addChild(numPagebar);
      }
      
      override protected function onNumTabBarHandler(param1:MoonEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:IconBtn = null;
         var _loc3_:Vector.<TaskVo> = TaskModelManager.getIns().getCurrentPageVector(taskVos,onePageNum,numPagebar.tabbarIndex);
         removeIconBtn();
         var _loc2_:int = onePageNum * numPagebar.tabbarIndex;
         _loc5_ = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc4_ = iconBtns[_loc5_];
            _loc4_.visible = true;
            _loc4_.addEvent();
            _loc4_.index = _loc5_ + 1 + _loc2_;
            _loc4_.addData(taskVos[_loc5_ + _loc2_]);
            _loc5_++;
         }
      }
      
      private function removeIconBtn() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IconBtn = null;
         if(iconBtns)
         {
            _loc2_ = 0;
            while(_loc2_ < iconBtns.length)
            {
               _loc1_ = iconBtns[_loc2_];
               _loc1_.visible = false;
               _loc1_.removeEvent();
               _loc1_.removeData();
               _loc2_++;
            }
         }
      }
      
      override public function destroy() : void
      {
         removeIconBtn();
         super.destroy();
         NewGuidManager.getIns().remove();
         NewGuidManager.getIns().show(3);
      }
   }
}

