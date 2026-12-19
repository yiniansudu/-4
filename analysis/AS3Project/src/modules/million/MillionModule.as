package modules.million
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import models.vo.module.ItemVoManager;
   import models.vo.module.MilSoulVo;
   import models.vo.module.RewardVo;
   import models.vo.players.ItemVo;
   import modules.ModuleBasic;
   import modules.basic.BasicHelp;
   import modules.utils.CreateComponent;
   import modules.utils.prop.PropMessage;
   import org.moon.WarnBar;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McButton;
   
   public class MillionModule extends ModuleBasic
   {
      
      public static var allDay:int = 7;
      
      private var lookPanel:LookPanel;
      
      private var btnLQ:McButton;
      
      private var items:Vector.<MillionItem> = new Vector.<MillionItem>();
      
      private var curDay:int = 1;
      
      private var infos:Array = [];
      
      private var rewards:Array = [];
      
      private var isReward:Boolean;
      
      private var sendData:Object;
      
      private var curItem:MillionItem;
      
      private var propMessage:PropMessage;
      
      public var isSign:Boolean;
      
      public function MillionModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc1_:MillionItem = null;
         allDay = ItemVoManager.getIns().milSoulVos.length;
         this.moduleName = "million";
         mainContent = getMovieClip("main_panel");
         this.addChild(mainContent);
         mainContent.iconMc.visible = false;
         btnLQ = createMcButton("btn_getDay",mainContent);
         btnLQ.buttonmc.icon.gotoAndStop(4);
         lookPanel = new LookPanel();
         getBtn("btn_jlyl").addEventListener("click",onOpenLook);
         _loc3_ = 0;
         while(_loc3_ < allDay)
         {
            _loc2_ = allDay - 1 - _loc3_;
            _loc1_ = new MillionItem();
            this.addChild(_loc1_);
            _loc1_.x = 88 + _loc3_ * 96;
            _loc1_.y = 142;
            _loc1_.setDay(ItemVoManager.getIns().milSoulVos[_loc2_]);
            _loc1_.newAddEventListener("change",onSend);
            items.push(_loc1_);
            _loc3_++;
         }
         items.reverse();
         propMessage = createPropBodyMessage(269,391,2,2,20);
         getAllMoney();
         this.help = new BasicHelp(mainContent);
         this.help.setHelpTipId(280);
         this.createTitleText(145,550,241,"",449,"left",18,0);
         this.createtTitleTextMultiline(143,461,685,80,"",448,18,0);
      }
      
      private function updateProp(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc4_:ItemVo = null;
         var _loc2_:int = allDay - 1;
         param1 = param1 > _loc2_ ? _loc2_ : param1;
         removePropBodyAll(propMessage);
         var _loc5_:MilSoulVo = ItemVoManager.getIns().milSoulVos[param1];
         var _loc3_:RewardVo = ItemVoManager.getIns().getRewardById(_loc5_.rewardId);
         _loc6_ = 0;
         while(_loc6_ < _loc3_.itemIds.length)
         {
            if(_loc6_ < propMessage.propBodys.length)
            {
               _loc4_ = new ItemVo();
               _loc4_.setItemIdNum(_loc3_.itemIds[_loc6_],_loc3_.nums[_loc6_]);
               propMessage.propBodys[_loc6_].addPropByItemVo(_loc4_);
            }
            _loc6_++;
         }
         addPropBodyEvent(propMessage);
      }
      
      private function onSend(param1:MoonEvent) : void
      {
         var warnBar:WarnBar;
         var e:MoonEvent = param1;
         curItem = e.currentTarget as MillionItem;
         var frame:int = int(curItem.btnmc.buttonmc.icon.currentFrame);
         var my:MillionModule = this;
         if(frame == 1)
         {
            my.play({
               "type":1,
               "day":curItem.day
            });
         }
         else if(frame == 2)
         {
            warnBar = CreateComponent.createWarnBar("确定花费" + curItem.vo.reSignPointTicket + "点券重摇吗?");
            warnBar.newAddEventListener("sure",(function():*
            {
               var onSure:Function;
               return onSure = function(param1:MoonEvent):void
               {
                  my.play({
                     "type":2,
                     "day":curItem.day
                  });
               };
            })());
         }
         else if(curItem.day <= int(infos.length + 1))
         {
            warnBar = CreateComponent.createWarnBar("确定花费" + curItem.vo.fillSignPointTicket + "点券补签吗?");
            warnBar.newAddEventListener("sure",(function():*
            {
               var onSure:Function;
               return onSure = function(param1:MoonEvent):void
               {
                  my.play({
                     "type":3,
                     "day":curItem.day
                  });
               };
            })());
         }
         else
         {
            CreateComponent.createAutoWarnBar("请按顺序补签");
         }
      }
      
      private function play(param1:Object) : void
      {
         sendData = param1;
         this.backFunction(sendData);
         var _loc2_:MillionModule = this;
      }
      
      override protected function onMoonHandler(param1:MoonEvent) : void
      {
         this.backFunction({
            "type":4,
            "day":rewards.length + 1
         });
      }
      
      protected function onOpenLook(param1:MouseEvent) : void
      {
         this.addChild(lookPanel);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      public function setData(param1:Object) : void
      {
         var _loc7_:int = 0;
         var _loc5_:MillionItem = null;
         var _loc2_:int = 0;
         var _loc4_:Array = param1.time || [];
         var _loc6_:int = int(_loc4_.length == 0 ? 0 : _loc4_[_loc4_.length - 1]);
         curDay = param1.curDay;
         infos = param1.info;
         rewards = param1.extraReward || [];
         isReward = param1.reward;
         var _loc3_:int = rewards.length + 1;
         mainContent.day.gotoAndStop(_loc3_ >= allDay ? allDay : _loc3_);
         mainContent.titleDay.gotoAndStop(allDay - 6);
         _loc7_ = curDay;
         while(_loc7_ < allDay)
         {
            if(_loc7_ < items.length)
            {
               _loc5_ = items[_loc7_];
               imageIsGray(_loc5_,true);
               _loc5_.btnmc.removeEvent();
               _loc5_.btnmc.isButtonModel = false;
            }
            _loc7_++;
         }
         _loc7_ = 0;
         while(_loc7_ < infos.length)
         {
            _loc5_ = items[_loc7_];
            _loc5_.btnmc.buttonmc.icon.gotoAndStop(2);
            if(isSign == true)
            {
               _loc2_ = sendData.day - 1;
               if(_loc2_ == _loc7_)
               {
                  _loc5_.play();
                  _loc5_.stop(infos[_loc2_]);
                  _loc5_.effect.visible = false;
               }
            }
            else
            {
               _loc5_.setMoney(infos[_loc7_]);
            }
            _loc7_++;
         }
         _loc7_ = int(infos.length);
         while(_loc7_ < curDay)
         {
            if(_loc7_ < items.length)
            {
               _loc5_ = items[_loc7_];
               _loc5_.btnmc.buttonmc.icon.gotoAndStop(3);
               if(_loc7_ == infos.length && _loc6_ != curDay && curDay <= allDay)
               {
                  _loc5_.btnmc.buttonmc.icon.gotoAndStop(1);
                  if(_loc5_.btnmc.buttonmc.visible == true)
                  {
                     _loc5_.effect.visible = true;
                  }
               }
            }
            _loc7_++;
         }
         if(curDay < allDay || infos.length == 0)
         {
            imageIsGray(getBtn("btn_lq"),true);
            getBtn("btn_lq").mouseEnabled = false;
         }
         else
         {
            imageIsGray(getBtn("btn_lq"),false);
            getBtn("btn_lq").mouseEnabled = true;
         }
         if(rewards.length == infos.length)
         {
            imageIsGray(btnLQ.buttonmc,true);
            btnLQ.removeEvent();
            btnLQ.isButtonModel = false;
            if(rewards.length == allDay)
            {
               btnLQ.buttonmc.icon.gotoAndStop(5);
            }
         }
         else
         {
            imageIsGray(btnLQ.buttonmc,false);
            btnLQ.addEvent();
            btnLQ.isButtonModel = true;
            btnLQ.buttonmc.icon.gotoAndStop(4);
         }
         if(isReward == true)
         {
            getBtn("btn_lq").visible = false;
            mainContent.iconMc.visible = true;
            _loc7_ = 0;
            while(_loc7_ < items.length)
            {
               items[_loc7_].btnmc.buttonmc.visible = false;
               _loc7_++;
            }
         }
         updateProp(rewards.length);
      }
      
      public function getAllMoney() : Number
      {
         var _loc3_:int = 0;
         var _loc2_:String = "";
         _loc3_ = infos.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ += infos[_loc3_];
            _loc3_--;
         }
         _loc2_ += allDay == 7 ? "9" : "";
         return Number(_loc2_);
      }
      
      override public function destroy() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MillionItem = null;
         _loc2_ = 0;
         while(_loc2_ < allDay)
         {
            _loc1_ = items[_loc2_];
            _loc1_.newRemoveEventListener("change",onSend);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         items.length = 0;
         items = null;
         removePropBodyAll(propMessage);
         propMessage = null;
         super.destroy();
      }
   }
}

import flash.display.MovieClip;
import flash.events.Event;
import flash.events.MouseEvent;
import models.vo.module.ItemVoManager;
import models.vo.module.MilSoulVo;
import models.vo.module.RewardVo;
import models.vo.players.ItemVo;
import modules.basic.BasicView;
import modules.million.MillionModule;
import modules.utils.CreateComponent;
import modules.utils.prop.PropMessage;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class MillionItem extends BasicView
{
   
   public var btnmc:McButton;
   
   public var day:int;
   
   public var vo:MilSoulVo;
   
   public var effect:MovieClip;
   
   private var actions:Array;
   
   private var num:int = 20;
   
   private var isSend:Boolean;
   
   private var getnum:int = -1;
   
   public function MillionItem()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "million";
      mainPanel = getMovieClip("item_panel");
      this.addChild(mainPanel);
      effect = mainPanel.effect;
      effect.visible = false;
      effect.mouseEnabled = false;
      btnmc = createMcButton("btn_qd",mainPanel);
      btnmc.buttonmc.icon.gotoAndStop(1);
      actions = [mainPanel.numAction.mc1,mainPanel.numAction.mc2];
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      this.newDispatchEvent("change",day);
   }
   
   public function setDay(param1:MilSoulVo) : void
   {
      this.vo = param1;
      this.day = param1.id;
      mainPanel.day.gotoAndStop(day);
      mainPanel.num.visible = false;
      mainPanel.numAction.visible = false;
   }
   
   public function setMoney(param1:int) : void
   {
      mainPanel.num.visible = true;
      mainPanel.numAction.visible = false;
      mainPanel.mark.visible = false;
      if(param1 == 0)
      {
         mainPanel.num.gotoAndStop(10);
      }
      else
      {
         mainPanel.num.gotoAndStop(param1);
      }
   }
   
   public function play() : void
   {
      CreateComponent.createMask(-1);
      mainPanel.numAction.visible = true;
      mainPanel.num.visible = false;
      mainPanel.mark.visible = false;
      isSend = false;
      num = 20;
      this.addEventListener("enterFrame",onFrame);
   }
   
   public function stop(param1:*) : void
   {
      getnum = 9 - param1;
   }
   
   private function onFrame(param1:Event) : void
   {
      var _loc4_:int = 0;
      var _loc3_:MovieClip = null;
      var _loc2_:MovieClip = null;
      _loc4_ = 0;
      while(_loc4_ < actions.length)
      {
         actions[_loc4_].y += num;
         if(actions[_loc4_].y > 57)
         {
            _loc3_ = actions[_loc4_];
            _loc2_ = actions[1 - _loc4_];
            _loc3_.y = _loc2_.y - _loc2_.height;
            if(num > 5)
            {
               num -= 5;
            }
            if(num == 5 && isSend == false)
            {
               isSend = true;
            }
         }
         if(isSend && getnum >= 0)
         {
            _loc3_ = actions[_loc4_];
            if(_loc3_.y >= -57 * getnum)
            {
               this.removeEventListener("enterFrame",onFrame);
               _loc3_.y = -57 * getnum;
               CreateComponent.closeAutoWarnBar();
            }
         }
         _loc4_++;
      }
   }
}

class LookPanel extends BasicView
{
   
   private var propMessage:PropMessage;
   
   public function LookPanel()
   {
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "million";
      mainPanel = getMovieClip("look_panel");
      this.addChild(mainPanel);
      getBtn("btn_close").addEventListener("click",onClose);
      var _loc1_:int = 14;
      if(MillionModule.allDay == 8)
      {
         _loc1_ = 16;
      }
      propMessage = createPropBodyMessage(322,165,_loc1_,4,5,28);
      addProp();
   }
   
   private function addProp() : void
   {
      var _loc10_:int = 0;
      var _loc9_:RewardVo = null;
      var _loc7_:int = 0;
      var _loc3_:ItemVo = null;
      var _loc6_:int = int(propMessage.propBodys.length);
      var _loc2_:Array = [2,3,6,7,10,11];
      var _loc4_:MovieClip = this.getMc("bg");
      if(MillionModule.allDay == 8)
      {
         _loc2_.push(14,15);
         _loc4_.gotoAndStop(2);
      }
      _loc10_ = 0;
      while(_loc10_ < _loc2_.length)
      {
         propMessage.propBodys[_loc2_[_loc10_]].x += 150;
         _loc10_++;
      }
      var _loc5_:Vector.<MilSoulVo> = ItemVoManager.getIns().milSoulVos;
      var _loc8_:Array = [];
      _loc10_ = 0;
      while(_loc10_ < _loc5_.length)
      {
         _loc8_.push(_loc5_[_loc10_].rewardId);
         _loc10_++;
      }
      var _loc1_:int = 0;
      _loc10_ = 0;
      while(_loc10_ < _loc8_.length)
      {
         _loc9_ = ItemVoManager.getIns().getRewardById(_loc8_[_loc10_]);
         _loc7_ = 0;
         while(_loc7_ < _loc9_.itemIds.length)
         {
            if(_loc1_ < propMessage.propBodys.length)
            {
               _loc3_ = new ItemVo();
               _loc3_.setItemIdNum(_loc9_.itemIds[_loc7_],_loc9_.nums[_loc7_]);
               propMessage.propBodys[_loc1_].addPropByItemVo(_loc3_);
               _loc1_++;
            }
            _loc7_++;
         }
         _loc10_++;
      }
      addPropBodyEvent(propMessage);
   }
   
   private function onClose(param1:MouseEvent) : void
   {
      this.removeFromParent();
   }
   
   override public function dispose() : void
   {
      removePropBodyAll(propMessage);
      propMessage = null;
      getBtn("btn_close").removeEventListener("click",onClose);
   }
}
