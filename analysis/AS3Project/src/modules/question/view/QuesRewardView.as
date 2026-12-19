package modules.question.view
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.QuestionRewardVo;
   import modules.basic.BasicView;
   import modules.question.model.QuesModelManager;
   import modules.utils.CreateComponent;
   import org.moon.ScrollBar;
   import org.moon.event.MoonEvent;
   
   public class QuesRewardView extends BasicView
   {
      
      private var scrollBar:ScrollBar;
      
      private var container:MovieClip;
      
      private var items:Vector.<Item>;
      
      private var txt:TextField;
      
      public function QuesRewardView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "question";
         mainPanel = getMovieClip("reward_panel");
         this.addChild(mainPanel);
         items = new Vector.<Item>();
         container = mainPanel.container;
         txt = CreateComponent.createTextField(651,82,76,30,"center",22,16777113);
         this.addChild(txt);
         this.createTitleText(327,522,261,"生存积分和奖励每周将进行重置",0,"center",16,16777215,true);
      }
      
      override protected function render() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Item = null;
         scrollBar = CreateComponent.createScroll(container,707,125,491,386);
         this.addChild(scrollBar);
         var _loc2_:Vector.<QuestionRewardVo> = ItemVoManager.getIns().questionRewardVos;
         _loc3_ = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc1_ = new Item(_loc2_[_loc3_]);
            _loc1_.y = _loc3_ * (_loc1_.height + 3);
            _loc1_.newAddEventListener("REWARD",onReward);
            items.push(_loc1_);
            container.addChild(_loc1_);
            _loc3_++;
         }
      }
      
      private function onReward(param1:MoonEvent) : void
      {
         this.newDispatchEvent("REWARD",param1.data);
      }
      
      public function update() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         txt.text = "" + QuesModelManager.getIns().survivalInfoVo.totalPoint;
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.update();
            _loc2_++;
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Item = null;
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
         _loc2_ = 0;
         while(_loc2_ < items.length)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("REWARD",onReward);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         super.dispose();
      }
   }
}

import flash.display.MovieClip;
import flash.display.SimpleButton;
import flash.events.MouseEvent;
import flash.text.TextField;
import models.vo.module.QuestionRewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.question.model.QuesModelManager;
import modules.question.model.SurvivalInfoVo;
import modules.utils.CreateComponent;
import modules.utils.Unify;
import modules.utils.prop.PropBody;
import modules.utils.prop.PropMessage;
import org.moon.TipsManager;
import org.moon.event.MoonEvent;

class Item extends BasicView
{
   
   private var vo:QuestionRewardVo;
   
   private var propMessage:PropMessage;
   
   private var txt:TextField;
   
   private var curIndex:int = -1;
   
   private var isCanReward:Boolean;
   
   private var btns:Array = [];
   
   private var icons:Array = [];
   
   public function Item(param1:*)
   {
      this.vo = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      var _loc5_:int = 0;
      var _loc3_:ItemVo = null;
      var _loc2_:SimpleButton = null;
      var _loc1_:MovieClip = null;
      this.moduleName = "question";
      mainPanel = getMovieClip("reward_item");
      this.addChild(mainPanel);
      var _loc4_:int = int(vo.propIds.length);
      propMessage = createPropBodyMessage(100,30,_loc4_,_loc4_,32);
      _loc5_ = 0;
      while(_loc5_ < _loc4_)
      {
         _loc3_ = new ItemVo();
         _loc3_.id = vo.propIds[_loc5_];
         _loc3_.count = vo.nums[_loc5_];
         propMessage.propBodys[_loc5_].addPropByItemVo(_loc3_,6,6);
         propMessage.propBodys[_loc5_].data = _loc5_;
         _loc5_++;
      }
      _loc5_ = 0;
      while(_loc5_ < 4)
      {
         _loc2_ = this.getBtn("btn_" + _loc5_);
         _loc2_.addEventListener("click",onClick);
         btns.push(_loc2_);
         _loc1_ = this.getMc("icon_" + _loc5_);
         _loc1_.visible = false;
         icons.push(_loc1_);
         _loc5_++;
      }
      addPropBodyEvent(propMessage);
      txt = CreateComponent.createTextField(19,89,62,30,"center",22,4255509);
      this.addChild(txt);
   }
   
   override protected function createPropBodyMessage(param1:int = 0, param2:int = 0, param3:int = 1, param4:int = 0, param5:Number = 0, param6:Number = 0) : PropMessage
   {
      var _loc7_:PropMessage = new PropMessage(getClass("newPropBg"),param3,param4,param5,param6);
      this.addChild(_loc7_);
      _loc7_.x = param1;
      _loc7_.y = param2;
      return _loc7_;
   }
   
   private function onClick(param1:MouseEvent) : void
   {
      var _loc2_:String = param1.currentTarget.name;
      this.newDispatchEvent("REWARD",{
         "id":vo.id,
         "curIndex":_loc2_.split("_")[1]
      });
   }
   
   override protected function onMousePropHandler(param1:MoonEvent) : void
   {
      var _loc2_:PropBody = param1.currentTarget as PropBody;
      if(_loc2_.prop && param1.type == "mouseOver")
      {
         TipsManager.getIns().ShowPropTips(_loc2_.prop,_loc2_);
      }
   }
   
   private function setBtn(param1:Boolean) : void
   {
      var _loc3_:int = 0;
      var _loc2_:SimpleButton = null;
      _loc3_ = 0;
      while(_loc3_ < 4)
      {
         _loc2_ = this.getBtn("btn_" + _loc3_);
         btnIsMouseEnabled(_loc2_,param1);
         _loc3_++;
      }
   }
   
   public function update() : void
   {
      var _loc2_:String = null;
      var _loc5_:int = 0;
      var _loc3_:int = QuesModelManager.getIns().survivalInfoVo.totalPoint;
      Unify.hide(icons);
      Unify.hide(btns);
      _loc5_ = 0;
      while(_loc5_ < propMessage.propBodys.length)
      {
         btns[_loc5_].visible = true;
         _loc5_++;
      }
      if(_loc3_ < vo.questionIntegral)
      {
         isCanReward = false;
         _loc2_ = "#FF6600";
      }
      else
      {
         isCanReward = true;
         _loc2_ = "#40EF15";
      }
      setBtn(isCanReward);
      var _loc4_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
      for(var _loc1_:String in _loc4_.rewardList)
      {
         if(int(_loc1_) == vo.id)
         {
            Unify.hide(btns);
            icons[_loc4_.rewardList[_loc1_]].visible = true;
         }
      }
      txt.htmlText = TipsManager.selectColor(vo.questionIntegral + "",_loc2_);
   }
   
   override public function dispose() : void
   {
      var _loc1_:int = 0;
      removePropBodyAll(propMessage);
      if(btns)
      {
         _loc1_ = 0;
         while(_loc1_ < btns.length)
         {
            btns[_loc1_].removeEventListener("click",onClick);
            _loc1_++;
         }
         btns = icons = null;
      }
      super.dispose();
   }
}
