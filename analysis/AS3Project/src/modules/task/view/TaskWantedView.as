package modules.task.view
{
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import models.GameData;
   import models.configs.CommonConfig;
   import models.configs.LevelConfigVO;
   import models.managers.LevelModelManager;
   import models.managers.UserModelManager;
   import models.managers.VipModelManager;
   import models.vo.module.ShenyuWantedVo;
   import models.vo.module.TaskVo;
   import models.vo.task.TaskInfoVo;
   import models.vo.task.TaskListVo;
   import modules.basic.BasicView;
   import modules.task.model.TaskModelManager;
   import modules.utils.CreateComponent;
   import modules.utils.TipEvent;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   import org.moon.sun.McTabBar;
   
   public class TaskWantedView extends BasicView
   {
      
      private var items:Vector.<ItemView>;
      
      private var remainTxt:TextField;
      
      private var timeTxt:TextField;
      
      private var timer:Timer;
      
      private var _time:Number;
      
      private var _number:Number;
      
      private var _total:Number;
      
      private var data:Object;
      
      protected var tipEvent:TipEvent;
      
      protected var tabbar:McTabBar;
      
      protected var mcBtn:McButton;
      
      public var syWantedVo:ShenyuWantedVo;
      
      public function TaskWantedView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "task";
         items = new Vector.<ItemView>();
         syWantedVo = Unify.vo(1,"ShenyuWanted.xml");
      }
      
      private function checkTaskId(param1:Array) : void
      {
         var _loc9_:int = 0;
         var _loc3_:TaskVo = null;
         var _loc8_:int = 0;
         var _loc4_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:Vector.<TaskVo> = TaskModelManager.getIns().getWantedTaskVos();
         var _loc5_:int = int(param1.length);
         var _loc2_:int = !tabbar ? 0 : tabbar.tabbarIndex;
         _loc9_ = 0;
         while(_loc9_ < _loc7_.length)
         {
            _loc3_ = _loc7_[_loc9_];
            _loc8_ = _loc3_.id;
            _loc4_ = false;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               if(_loc8_ == param1[_loc6_])
               {
                  _loc4_ = true;
                  break;
               }
               _loc6_++;
            }
            if(_loc4_ == false)
            {
               if(_loc2_ == 0 && _loc3_.taskClass == 3 || _loc2_ == 1 && _loc3_.taskClass == 4)
               {
                  param1.push(_loc8_);
               }
            }
            _loc9_++;
         }
      }
      
      public function setData(param1:Object) : void
      {
         this.data = param1;
         if(param1.taskList)
         {
            this.initData();
         }
      }
      
      protected function initData() : void
      {
         var _loc6_:Array = null;
         var _loc8_:int = 0;
         var _loc4_:ItemView = null;
         var _loc1_:int = 0;
         var _loc7_:Date = null;
         var _loc5_:Date = null;
         var _loc3_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            _loc6_ = data.taskList.taskIdList;
            _loc3_ = int(data.time);
         }
         else
         {
            _loc6_ = [];
            for(var _loc2_:String in data.taskList.shenyu.tasks)
            {
               _loc6_.push(Number(_loc2_));
            }
            _loc3_ = int(data.taskList.shenyu.time);
         }
         _loc8_ = 0;
         while(_loc8_ < items.length)
         {
            _loc4_ = items[_loc8_];
            _loc4_.visible = false;
            _loc8_++;
         }
         if(_loc6_.length == 0)
         {
            this.alert(472);
         }
         if(_loc6_)
         {
            checkTaskId(_loc6_);
            _loc8_ = 0;
            while(_loc8_ < _loc6_.length && _loc8_ < items.length)
            {
               _loc1_ = int(_loc6_[_loc8_]);
               if(_loc1_ > 0)
               {
                  _loc4_ = items[_loc8_];
                  _loc4_.visible = true;
                  _loc4_.setData(_loc1_);
                  _loc4_.setTaskState(-1);
                  _loc4_.doubleReward(data.taskList.doubleReward);
                  _loc4_.newAddEventListener("RECEIVE_TASK",onSendMessage);
                  _loc4_.newAddEventListener("GO_BATTLE",onSendMessage);
                  _loc4_.newAddEventListener("GET_REWARD",onSendMessage);
               }
               _loc8_++;
            }
         }
         TaskModelManager.getIns().updateDoubleReward(data.taskList.doubleReward);
         if(data.remainTime && data.remainTime > 10000)
         {
            _time = data.remainTime;
         }
         else
         {
            _time = GameData.time + 46800000;
         }
         if(data.now)
         {
            GameData.time = data.now;
            _loc7_ = new Date(data.now);
            _loc5_ = new Date(data.now);
            _loc5_.setHours(23,59,59);
            _time = _loc5_.getTime() - _loc7_.getTime();
         }
         setTime();
         setNumber();
         updateItem();
      }
      
      public function isDoubleReward(param1:Object) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:Array = data.taskList.doubleReward;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            if(_loc2_[_loc3_] == param1.taskId)
            {
               return true;
            }
            _loc3_++;
         }
         return false;
      }
      
      public function updateItem(param1:int = -1) : void
      {
         var _loc6_:int = 0;
         var _loc2_:ItemView = null;
         var _loc3_:TaskListVo = null;
         var _loc4_:TaskInfoVo = null;
         var _loc5_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < items.length)
         {
            _loc2_ = items[_loc6_];
            if(_loc2_.vo)
            {
               _loc3_ = UserModelManager.getIns().getCurretPlayerInfo().taskListVo;
               _loc4_ = _loc3_.getTaskInfoById(_loc2_.vo.id);
               if(_loc4_)
               {
                  _loc2_.setTaskState(_loc4_.taskState);
               }
               _loc5_ = 0;
               while(_loc5_ < data.taskList.completeList.length)
               {
                  if(_loc2_.vo.id == data.taskList.completeList[_loc5_])
                  {
                     _loc2_.setTaskState(2);
                  }
                  _loc5_++;
               }
               if(param1 > 0)
               {
                  if(_loc2_.vo.id == param1)
                  {
                     _loc2_.setTaskState(2);
                  }
               }
            }
            _loc6_++;
         }
      }
      
      private function onSendMessage(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function initView() : void
      {
         var _loc3_:int = 0;
         var _loc1_:ItemView = null;
         mainPanel = getMovieClip("task_wanted");
         this.addChild(mainPanel);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent("btn_help",178);
         items = new Vector.<ItemView>();
         _loc3_ = 0;
         while(_loc3_ < 6)
         {
            _loc1_ = new ItemView();
            _loc1_.x = 149 + int(_loc3_ % 3) * (10 + _loc1_.width);
            _loc1_.y = 95 + int(_loc3_ / 3) * (-1 + _loc1_.height);
            _loc1_.visible = false;
            mainPanel.addChild(_loc1_);
            items.push(_loc1_);
            _loc3_++;
         }
         remainTxt = CreateComponent.createTextField(164,67,185,28,"left",20,16750899);
         timeTxt = CreateComponent.createTextField(470,67,218,28,"left",20,16750899);
         mainPanel.addChild(remainTxt);
         mainPanel.addChild(timeTxt);
         tabbar = this.getMcTabBar(["btn1","btn2"],mainPanel);
         tabbar.tabbarIndex = 0;
         var _loc2_:LevelConfigVO = LevelModelManager.getIns().getLevelByID(9001);
         if(_loc2_.passNum > 0)
         {
            this.show("btn2");
         }
         else
         {
            this.hide("btn2");
         }
         this.createButtonTime();
      }
      
      protected function createButtonTime() : void
      {
         if(Unify.isWeek567)
         {
            mcBtn = CreateComponent.createMcButtonTime(709,62,this,Unify.openTimeBoat,0.8);
         }
      }
      
      public function setNumber() : void
      {
         var _loc1_:int = 0;
         if(tabbar.tabbarIndex == 0)
         {
            _loc1_ = CommonConfig.wantedDayNum + VipModelManager.getIns().vipVo.wantedDayNum;
            _number = _loc1_ - this.data.taskList.wantedDayNum;
            _total = _loc1_;
         }
         else
         {
            _total = syWantedVo.weekNumber;
            _number = _total - this.data.taskList.shenyu.freeCnt;
         }
         this.updateNumber(0);
      }
      
      public function updateNumber(param1:int) : void
      {
         _number += param1;
         var _loc2_:String = "今日剩余次数：";
         if(tabbar.tabbarIndex == 1)
         {
            _loc2_ = "本周剩余次数：";
         }
         remainTxt.text = _loc2_ + _number + "/" + _total;
      }
      
      private function setTime() : void
      {
         var _loc1_:Date = new Date();
         _time += _loc1_.getTime();
         removeTime();
         timer = new Timer(1000);
         timer.addEventListener("timer",onTimer);
         timer.start();
         onTimer();
      }
      
      private function onTimer(param1:TimerEvent = null) : void
      {
         var _loc2_:Array = Unify.getTimeArray(_time);
         if(_loc2_.length == 3)
         {
            timeTxt.text = "下次任务刷新 " + numFormat(_loc2_[0]) + ":" + numFormat(_loc2_[1]) + ":" + numFormat(_loc2_[2]);
         }
         else
         {
            onTimeOver();
         }
      }
      
      private function numFormat(param1:int) : String
      {
         return param1 > 9 ? "" + param1 : "0" + param1;
      }
      
      private function onTimeOver() : void
      {
         trace("时间到");
         removeTime();
         this.newDispatchEvent("REFRESH_WANTED_TASK");
      }
      
      private function removeTime() : void
      {
         if(timer)
         {
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:ItemView = null;
         removeTime();
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("RECEIVE_TASK",onSendMessage);
            _loc1_.newRemoveEventListener("GO_BATTLE",onSendMessage);
            _loc1_.newRemoveEventListener("GET_REWARD",onSendMessage);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
      }
      
      public function get number() : Number
      {
         return _number;
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         if(tabbar.tabbarIndex === 0)
         {
            tipEvent.updateTip("btn_help","",178);
         }
         else
         {
            tipEvent.updateTip("btn_help","",245);
         }
         this.newDispatchEvent("change",tabbar.tabbarIndex);
         var _loc2_:Boolean = tabbar.tabbarIndex === 1;
         this.getBtn("btn_refresh").visible = _loc2_;
         if(mcBtn)
         {
            mcBtn.buttonmc.visible = !_loc2_;
         }
      }
      
      public function get wantType() : Number
      {
         return tabbar.tabbarIndex;
      }
      
      public function get total() : Number
      {
         return _total;
      }
   }
}

import com.game.net.AssetItem;
import com.game.net.AssetManager;
import com.game.net.AssetsURL;
import flash.display.Bitmap;
import flash.display.MovieClip;
import flash.text.TextField;
import models.managers.UserModelManager;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.module.TaskVo;
import modules.basic.BasicView;
import modules.task.model.TaskModelManager;
import modules.utils.CreateComponent;
import modules.utils.MaterialManager;
import modules.utils.Unify;
import modules.utils.prop.PropList;
import org.moon.TextManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class ItemView extends BasicView
{
   
   public var vo:TaskVo;
   
   private var btnAll:McButton;
   
   private var btnReward:McButton;
   
   private var btnName:MovieClip;
   
   private var rewardVo:RewardVo;
   
   private var spiritTxt:TextField;
   
   private var expTxt:TextField;
   
   private var itemTxt:TextField;
   
   private var nameTxt:TextField;
   
   private var taskState:int = -1;
   
   private var icon:Bitmap;
   
   private var url:String;
   
   public function ItemView()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "task";
      mainPanel = getMovieClip("wantedItem");
      this.addChild(mainPanel);
      btnName = getMovieClip("btnName");
      btnName.stop();
      btnAll = getMcButton(mainPanel.btn_bg);
      mainPanel.btn_bg.addChild(btnName);
      btnReward = getMcButton(mainPanel.btn_lqjl);
      btnReward.buttonmc.visible = false;
      mainPanel.completeIcon.visible = false;
      expTxt = CreateComponent.createTextField(70,118,130,23,"left",16,0,false);
      spiritTxt = CreateComponent.createTextField(70,140,130,23,"left",16,0,false);
      itemTxt = CreateComponent.createTextField(70,162,130,23,"left",16,0,false);
      nameTxt = CreateComponent.createTextField(30,10,154,23,"center",18,0,true,13736286);
      mainPanel.addChild(spiritTxt);
      mainPanel.addChild(expTxt);
      mainPanel.addChild(itemTxt);
      mainPanel.addChildAt(nameTxt,1);
      spiritTxt.text = "10000灵魂";
      expTxt.text = "1000经验";
      itemTxt.text = "道具名道具名";
   }
   
   public function setData(param1:int) : void
   {
      var _loc2_:Array = null;
      var _loc5_:int = 0;
      var _loc3_:int = 0;
      this.vo = TaskModelManager.getIns().getTaskVoById(param1);
      if(this.vo == null)
      {
         this.visible = false;
         return;
      }
      var _loc4_:int = int(vo["rewardId" + Unify.getRoleFrame(UserModelManager.getIns().getCurretPlayerInfo().p1.charID)]);
      rewardVo = ItemVoManager.getIns().getRewardById(_loc4_);
      spiritTxt.text = rewardVo.spirit + "灵魂";
      expTxt.text = rewardVo.exp + "经验";
      itemTxt.text = "";
      if(rewardVo.itemIds.length > 0)
      {
         _loc2_ = [];
         _loc5_ = 0;
         while(_loc5_ < rewardVo.itemIds.length)
         {
            _loc3_ = int(rewardVo.itemIds[_loc5_]);
            _loc2_.push(ItemVoManager.getIns().getPropName(_loc3_));
            _loc5_++;
         }
         itemTxt.text = _loc2_.join(",");
      }
      nameTxt.text = vo.name;
      btnName.gotoAndStop(btnName.totalFrames);
      url = vo.icon;
      startLoadIcon();
   }
   
   public function setTaskState(param1:int) : void
   {
      mainPanel.completeIcon.visible = false;
      mainPanel.finishIcon.visible = false;
      if(param1 == -1)
      {
         btnAll.buttonmc.visible = true;
         btnReward.buttonmc.visible = false;
      }
      else if(param1 == 0)
      {
         btnName.gotoAndStop(vo.wantedTaskType);
      }
      else if(param1 == 1)
      {
         btnAll.buttonmc.visible = false;
         btnReward.buttonmc.visible = true;
         mainPanel.completeIcon.visible = true;
      }
      else if(param1 == 2)
      {
         btnAll.buttonmc.visible = false;
         btnReward.buttonmc.visible = false;
         mainPanel.completeIcon.visible = true;
         mainPanel.finishIcon.visible = true;
      }
   }
   
   public function doubleReward(param1:Array) : void
   {
      var _loc2_:int = 0;
      this.hide("doubleReward");
      if(this.vo && param1)
      {
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            if(param1[_loc2_] == this.vo.id)
            {
               nameTxt.htmlText = TextManager.yellow(nameTxt.text);
               this.show("doubleReward");
            }
            _loc2_++;
         }
      }
   }
   
   private function startLoadIcon() : void
   {
      removeIcon();
      if(PropList.dataTask[url] == null)
      {
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         icon.x = 148 - icon.width >> 1;
         icon.y = 74 - icon.height >> 1;
         mainPanel.container.addChild(icon);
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
      if(mainPanel && icon)
      {
         mainPanel.container.addChild(icon);
      }
   }
   
   private function removeIcon() : void
   {
      if(mainPanel && icon)
      {
         if(mainPanel.container.contains(icon))
         {
            mainPanel.container.removeChild(icon);
         }
         icon = null;
      }
   }
   
   private function getMcButton(param1:MovieClip) : McButton
   {
      var _loc2_:McButton = new McButton();
      _loc2_.buttonmc = param1;
      _loc2_.addEvent();
      _loc2_.isButtonModel = true;
      _loc2_.newAddEventListener("event-up",onClick);
      return _loc2_;
   }
   
   private function onClick(param1:MoonEvent) : void
   {
      var _loc2_:McButton = param1.currentTarget as McButton;
      if(_loc2_ == btnAll)
      {
         if(btnName.currentFrame == btnName.totalFrames)
         {
            this.newDispatchEvent("RECEIVE_TASK",vo);
         }
         else
         {
            this.newDispatchEvent("GO_BATTLE",vo);
         }
      }
      else
      {
         this.newDispatchEvent("GET_REWARD",vo);
      }
   }
   
   override public function dispose() : void
   {
      btnAll.removeEvent();
      btnReward.removeEvent();
      btnAll.newRemoveEventListener("event-up",onClick);
      btnReward.newRemoveEventListener("event-up",onClick);
      btnAll.removeFromParent(true);
      btnReward.removeFromParent(true);
      btnAll = null;
      btnReward = null;
   }
}
