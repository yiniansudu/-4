package modules.neZhaNew.view
{
   import modules.basic.BasicViewNumPage;
   import modules.neZhaNew.model.NeZhaNewProxy;
   import modules.utils.Unify;
   import org.moon.event.MoonEvent;
   
   public class NZTaskView extends BasicViewNumPage
   {
      
      protected var configs:Array = [];
      
      protected var items:Array = [];
      
      public function NZTaskView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BItem = null;
         mainPanel = addMovieClip("taskView");
         super.render();
         configs = NeZhaNewProxy.fightTask;
         Unify.arraySortByParam(configs,"id");
         onePageNum = 3;
         _loc2_ = 0;
         while(_loc2_ < onePageNum)
         {
            _loc1_ = new BItem(this.getMc("item" + _loc2_));
            _loc1_.newAddEventListener("event-click",onClick);
            this.addChild(_loc1_);
            items.push(_loc1_);
            _loc2_++;
         }
         this.total = configs.length;
         this.createNumPageBar(total,475,512);
      }
      
      private function onClick(param1:MoonEvent) : void
      {
         this.newDispatchEvent("event-click",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BItem = null;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override protected function updateViewer(param1:int) : void
      {
         var _loc4_:int = 0;
         var _loc2_:BItem = null;
         var _loc3_:int = 0;
         Unify.hide(this.items);
         _loc4_ = 0;
         while(_loc4_ < onePageNum)
         {
            _loc2_ = items[_loc4_];
            _loc3_ = this.getIndex(_loc4_);
            if(_loc3_ < configs.length)
            {
               _loc2_.visible = true;
               _loc2_.setData(configs[_loc3_]);
            }
            _loc4_++;
         }
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.managers.ActivityTaskManager;
import models.vo.module.ActivityTaskDataVo;
import models.vo.module.ActivityTaskVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.utils.Unify;

class BItem extends BasicView
{
   
   public var txtTitle:TextField;
   
   protected var tvo:ActivityTaskVo;
   
   public function BItem(param1:MovieClip)
   {
      super();
      this.mainPanel = param1;
      this.addChild(param1);
      txtTitle = this.createTextField(32,40,120,23,"center",20,16756224);
      this.addItem(txtTitle);
      this.pMessage = this.createPropBodyMessage(177,20,4,4,26);
      this.addItem(pMessage);
      this.addBtnEventByName("btn_getReward");
   }
   
   public function setData(param1:Object) : void
   {
      var _loc3_:int = 0;
      tvo = param1 as ActivityTaskVo;
      txtTitle.text = tvo.name;
      var _loc2_:RewardVo = Unify.vo(tvo.rewardId,"Reward.xml");
      Unify.hide(pMessage.array);
      this.removePropBodyAll(pMessage);
      _loc3_ = 0;
      while(_loc3_ < _loc2_.itemIds.length)
      {
         pMessage.propBodys[_loc3_].addPropByItemVo(new ItemVo(_loc2_.itemIds[_loc3_],_loc2_.nums[_loc3_]));
         pMessage.propBodys[_loc3_].visible = true;
         _loc3_++;
      }
      this.addPropBodyEvent(pMessage);
      this.update();
   }
   
   public function update() : void
   {
      var _loc3_:ActivityTaskDataVo = ActivityTaskManager.getIns().getTaskDataVo(tvo.id);
      var _loc4_:Boolean = _loc3_.isComplete;
      var _loc2_:SimpleButton = this.getBtn("btn_getReward");
      var _loc1_:Boolean = _loc3_.canGetReward;
      this.buttonIsGray(_loc2_,!_loc1_);
      _loc2_.visible = !_loc4_;
      this.getMc("getIcon").visible = _loc4_;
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
}
