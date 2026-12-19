package modules.oldPlayer.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.oldPlayer.model.OldPlayerProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McProgressBar;
   
   public class OPRewardView extends BasicView
   {
      
      protected var txtScore:TextField;
      
      protected var pageBar:McProgressBar;
      
      protected var items:Array = [];
      
      protected var btns:Array = [];
      
      protected var tasks:Array;
      
      public function OPRewardView()
      {
         super();
      }
      
      override protected function render() : void
      {
         mainPanel = addMovieClip("reward_panel");
         super.render();
         this.createTitleText(265,171,416,"",376,"center",18,16770464,true);
         txtScore = this.createTextField(137,441,77,39,"center",30,16765440);
         pageBar = this.getMcProgress(this.getMc("pageBar"));
         tasks = OldPlayerProxy.task;
         initTask();
         initBtn();
         this.update();
      }
      
      private function initBtn() : void
      {
         var _loc3_:int = 0;
         var _loc1_:BtnMc = null;
         var _loc2_:Array = OldPlayerProxy.help.returnScore.split(";");
         _loc3_ = 1;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new BtnMc(this.getMc("btn" + _loc3_),_loc2_[_loc3_]);
            _loc1_.newAddEventListener("complete",onClick);
            btns.push(_loc1_);
            _loc3_++;
         }
      }
      
      private function initTask() : void
      {
         var _loc2_:int = 0;
         var _loc1_:TaskItem = null;
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _loc1_ = new TaskItem(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            items.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent(param1.type,param1.data);
      }
      
      public function update() : void
      {
         var _loc6_:int = 0;
         var _loc3_:TaskItem = null;
         var _loc1_:BtnMc = null;
         var _loc5_:Object = Unify.currPlayer.oldPlayerReturn;
         var _loc2_:Object = _loc5_.reward;
         var _loc4_:int = int(_loc5_.returnScore);
         txtScore.text = String(_loc4_);
         pageBar.value = _loc4_ / pageBar.totalFrames;
         _loc6_ = 0;
         while(_loc6_ < 4)
         {
            _loc3_ = items[_loc6_];
            _loc3_.setData(tasks[_loc6_]);
            _loc6_++;
         }
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc1_ = btns[_loc6_];
            _loc1_.update();
            _loc6_++;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ActivityTaskManager;
import models.vo.module.ActivityTaskDataVo;
import models.vo.module.ActivityTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class TaskItem extends BasicView
{
   
   private var txtName:TextField;
   
   private var txtPro:TextField;
   
   private var txtScore:TextField;
   
   private var config:ActivityTaskVo;
   
   protected var propMessage:PropMessage;
   
   public function TaskItem(param1:MovieClip)
   {
      this.mainPanel = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      txtName = this.createTextField(21,20,180,23,"left",16,16773587);
      txtPro = this.createTextField(26,47,90,21,"left",14,0,false);
      txtScore = this.createTextField(257,12,90,21,"center",14,0,false);
      propMessage = this.createPropBodyMessage(202,15);
      this.addItem(txtName);
      this.addItem(txtPro);
      this.addItem(txtScore);
      this.addItem(propMessage);
      this.addBtnEventByName("btn");
   }
   
   public function setData(param1:Object) : void
   {
      config = param1 as ActivityTaskVo;
      var _loc2_:ActivityTaskDataVo = ActivityTaskManager.getIns().getTaskDataVo(config.id);
      var _loc3_:int = int(Unify.vo(config.rewardId,"Reward.xml").returnScore);
      txtName.text = config.name;
      txtScore.text = _loc3_ + "回归积分";
      txtPro.text = _loc2_.getShowProgress(param1 as ActivityTaskVo);
      var _loc4_:RewardVo = Unify.vo(param1.rewardId,"Reward.xml");
      this.removePropBodyAll(propMessage);
      propMessage.propBodys[0].addPropByItemVo(new ItemVo(_loc4_.itemIds[0],_loc4_.nums[0]));
      this.addPropBodyEvent(propMessage);
      this.hide("icon");
      this.buttonIsGray(this.getBtn("btn"),true);
      if(_loc2_.canGetReward)
      {
         this.buttonIsGray(this.getBtn("btn"),false);
      }
      else if(_loc2_.isComplete)
      {
         this.hide("btn");
         this.show("icon");
      }
   }
   
   override protected function onBtnClick(param1:MouseEvent) : void
   {
      this.newDispatchEvent("event-click",{"qId":config.id});
   }
   
   override public function dispose() : void
   {
      this.removeBtnEventByName("btn");
      super.dispose();
   }
}

class BtnMc extends BasicView
{
   
   private var button:McButton;
   
   private var count:int = 0;
   
   public function BtnMc(param1:MovieClip, param2:*)
   {
      super();
      this.mainPanel = param1;
      this.count = param2;
      button = new McButton();
      button.buttonmc = param1;
      button.addEvent();
      button.isButtonModel = true;
      button.newAddEventListener("event-down",onMoonHandler);
      param1.addEventListener("mouseOver",onTip);
      this.update();
   }
   
   protected function onTip(param1:MouseEvent) : void
   {
      var _loc2_:Object = {
         30:377,
         80:378,
         200:379
      };
      TipsManager.getIns().showSimple(TipsManager.white(Unify.tip(_loc2_[count])),this.mainPanel);
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("complete",{"index":count});
   }
   
   public function update() : void
   {
      this.hides(["icon","light"]);
      var _loc1_:Object = Unify.currPlayer.oldPlayerReturn;
      if(_loc1_.reward[count])
      {
         this.show("icon");
         this.removeBtn();
      }
      else if(_loc1_.returnScore >= count)
      {
         this.show("light");
      }
   }
   
   protected function removeBtn() : void
   {
      if(button)
      {
         button.removeEvent();
         button.newRemoveEventListener("event-down",onMoonHandler);
         button = null;
      }
   }
   
   override public function dispose() : void
   {
      this.removeBtn();
      super.dispose();
   }
}
