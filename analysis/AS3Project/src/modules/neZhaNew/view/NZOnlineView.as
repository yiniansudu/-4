package modules.neZhaNew.view
{
   import flash.text.TextField;
   import flash.utils.setTimeout;
   import models.managers.ActivityTaskManager;
   import models.vo.module.ActivityTaskDataVo;
   import models.vo.module.ActivityTaskVo;
   import modules.basic.BasicView;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class NZOnlineView extends BasicView
   {
      
      protected var txtCurr:TextField;
      
      protected var configs:Array = [];
      
      protected var items:Array = [];
      
      protected var timeNum:int;
      
      public function NZOnlineView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BItem = null;
         mainPanel = addMovieClip("onlineView");
         super.render();
         configs = NeZhaNewProxy.onlineTask;
         Unify.arraySortByParam(configs,"id");
         _loc2_ = 0;
         while(_loc2_ < configs.length)
         {
            _loc1_ = new BItem(this.getMc("item" + _loc2_));
            _loc1_.setData(configs[_loc2_]);
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         txtCurr = this.createTextField(477,151,50,42,"center",32,16775574);
         this.updateTime();
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      private function updateTime() : void
      {
         var _loc2_:ActivityTaskVo = null;
         var _loc1_:ActivityTaskDataVo = null;
         var _loc3_:int = 0;
         if(txtCurr)
         {
            _loc2_ = configs[configs.length - 1];
            _loc1_ = ActivityTaskManager.getIns().getTaskDataVo(_loc2_.id);
            _loc3_ = _loc1_.progress[0] / 1000;
            timeNum = _loc3_ / 60;
            if(timeNum > Number(_loc2_.targetNum))
            {
               timeNum = Number(_loc2_.targetNum);
            }
            txtCurr.text = String(timeNum);
            setTimeout(updateTime,30000);
            this.update();
         }
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc3_:BItem = null;
         var _loc2_:int = 0;
         var _loc1_:Boolean = false;
         _loc4_ = 0;
         while(_loc4_ < items.length)
         {
            _loc3_ = items[_loc4_];
            _loc3_.update(timeNum);
            if(_loc3_.isComplete)
            {
               _loc2_++;
            }
            else if(_loc3_.rewardParam)
            {
               _loc1_ = true;
            }
            _loc4_++;
         }
         if(_loc2_ == items.length)
         {
            this.hide("btn_getAll");
         }
         else
         {
            this.buttonIsGray(this.getBtn("btn_getAll"),!_loc1_);
         }
      }
      
      public function get allRewardParam() : Object
      {
         var _loc2_:int = 0;
         var _loc1_:BItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            if(_loc1_.rewardParam)
            {
               return _loc1_.rewardParam;
            }
            _loc2_++;
         }
         return null;
      }
      
      override public function dispose() : void
      {
         if(txtCurr)
         {
            txtCurr = null;
            configs = null;
            items = null;
         }
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ActivityTaskManager;
import models.vo.BuffSceneConfigVo;
import models.vo.module.ActivityTaskDataVo;
import models.vo.module.ActivityTaskVo;
import models.vo.module.ItemVoManager;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.TipEvent;
import modules.utils.Unify;

class BItem extends BasicView
{
   
   public var txtTime:TextField;
   
   private var buffIcon:MovieClip;
   
   private var tipEvent:TipEvent;
   
   private var tvo:ActivityTaskVo;
   
   private var avo:ActivityTaskDataVo;
   
   public function BItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.addChild(param1);
      txtTime = this.createTextField(5,-4,83,23,"center",16,16756224);
      this.addItem(txtTime);
      this.pMessage = this.createPropBodyMessage(18,18,1);
      this.addItem(pMessage);
      this.addBtnEventByName("btn_getReward");
   }
   
   public function update(param1:int) : void
   {
      avo = ActivityTaskManager.getIns().getTaskDataVo(tvo.id);
      var _loc4_:Boolean = Boolean(avo.isComplete);
      var _loc3_:SimpleButton = this.getBtn("btn_getReward");
      var _loc2_:Boolean = param1 >= Number(tvo.targetNum);
      if(!_loc4_ && _loc2_)
      {
         avo.setCanGetReward();
      }
      this.buttonIsGray(_loc3_,!_loc2_);
      _loc3_.visible = !_loc4_;
      this.getMc("getIcon").visible = _loc4_;
   }
   
   public function setData(param1:Object) : void
   {
      var _loc2_:RewardVo = null;
      var _loc3_:BuffSceneConfigVo = null;
      tvo = param1 as ActivityTaskVo;
      txtTime.text = tvo.targetNum + "分钟";
      if(tvo.rewardType == 1)
      {
         _loc2_ = Unify.vo(tvo.rewardId,"Reward.xml");
         pMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc2_.itemIds[0],_loc2_.nums[0]));
         this.addPropBodyEvent(pMessage);
      }
      else
      {
         this.moduleName = "neZhaNew";
         buffIcon = this.addMovieClip("buffIcon");
         buffIcon.x = pMessage.x;
         buffIcon.y = pMessage.y;
         buffIcon.name = "buffIcon";
         this.addItem(buffIcon);
         _loc3_ = ItemVoManager.getIns().getBuffSceneConfigVoById(tvo.rewardId);
         tipEvent = new TipEvent(mainPanel);
         tipEvent.addDisplayEvent(buffIcon.name,0,_loc3_.describe.split(";")[0]);
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",rewardParam);
   }
   
   public function get rewardParam() : Object
   {
      var _loc1_:SimpleButton = this.getBtn("btn_getReward");
      if(_loc1_.visible && _loc1_.mouseEnabled)
      {
         return {"qId":tvo.id};
      }
      return null;
   }
   
   public function get isComplete() : Boolean
   {
      return avo.isComplete;
   }
   
   override public function dispose() : void
   {
      if(tipEvent)
      {
         tipEvent.dispose();
         tipEvent = null;
         buffIcon = null;
         this.removeBtnEventByName("btn_getReward");
      }
      super.dispose();
   }
}
