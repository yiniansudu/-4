package modules.question.view
{
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.question.model.QuesModelManager;
   import modules.question.model.SurvivalInfoVo;
   import modules.utils.CreateComponent;
   import org.moon.event.MoonEvent;
   
   public class QuesStartView extends BasicView
   {
      
      private var dayItems:Vector.<DayItem>;
      
      private var totalTxt:TextField;
      
      public function QuesStartView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:DayItem = null;
         this.moduleName = "question";
         mainPanel = getMovieClip("start_panel");
         this.addChild(mainPanel);
         totalTxt = CreateComponent.createTextField(68,84,76,30,"center",22,16777113,false);
         totalTxt.text = "0";
         mainPanel.addChild(totalTxt);
         dayItems = new Vector.<DayItem>();
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            _loc1_ = new DayItem(_loc2_);
            _loc1_.x = 30 + _loc2_ * 126;
            _loc1_.y = 317;
            _loc1_.newAddEventListener("START",onStart);
            mainPanel.addChild(_loc1_);
            dayItems.push(_loc1_);
            _loc2_++;
         }
      }
      
      private function onStart(param1:MoonEvent) : void
      {
         this.newDispatchEvent("START",param1.data);
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         var _loc2_:DayItem = null;
         var _loc5_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc5_.pointList.length - 1)
         {
            _loc1_ = int(_loc5_.pointList[_loc4_ + 1]);
            if(_loc4_ < dayItems.length)
            {
               _loc2_ = dayItems[_loc4_];
               _loc2_.update(_loc1_);
               _loc3_ += _loc1_;
            }
            _loc4_++;
         }
         totalTxt.text = "" + _loc3_;
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:DayItem = null;
         _loc2_ = 0;
         while(_loc2_ < 7)
         {
            _loc1_ = dayItems[_loc2_];
            _loc1_.newRemoveEventListener("START",onStart);
            _loc1_.dispose();
            _loc1_ = null;
            _loc2_++;
         }
         dayItems.length = 0;
         dayItems = null;
         super.dispose();
      }
   }
}

import flash.text.TextField;
import models.configs.CommonConfig;
import modules.basic.BasicView;
import modules.question.model.QuesModelManager;
import modules.question.model.SurvivalInfoVo;
import modules.utils.CreateComponent;
import org.moon.WarnBar;
import org.moon.event.MoonEvent;
import org.moon.sun.McButton;

class DayItem extends BasicView
{
   
   private var mcBtn:McButton;
   
   private var index:int;
   
   private var numTxt:TextField;
   
   public function DayItem(param1:int)
   {
      this.index = param1;
      super();
   }
   
   override protected function initialization() : void
   {
      this.moduleName = "question";
      mainPanel = getMovieClip("day_panel");
      this.addChild(mainPanel);
      mainPanel.icon.gotoAndStop(index + 1);
      mainPanel.bg.gotoAndStop(2);
      mcBtn = createMcButton("btn");
      mcBtn.buttonmc.icon.gotoAndStop(1);
      numTxt = CreateComponent.createTextField(23,81,76,30,"center",22,16777113,false);
      numTxt.text = "0";
      mainPanel.addChild(numTxt);
   }
   
   public function update(param1:int) : void
   {
      numTxt.text = "" + param1;
      var _loc3_:SurvivalInfoVo = QuesModelManager.getIns().survivalInfoVo;
      var _loc2_:int = index + 1;
      if(_loc2_ > _loc3_.day)
      {
         mainPanel.bg.gotoAndStop(3);
         mcBtn.buttonmc.icon.gotoAndStop(4);
         mcBtn.removeEvent();
         mcBtn.isButtonModel = false;
         imageIsGray(mcBtn.buttonmc,true);
      }
      else if(_loc2_ < _loc3_.day)
      {
         mcBtn.buttonmc.icon.gotoAndStop(3);
         mainPanel.bg.gotoAndStop(1);
      }
      else if(_loc2_ == _loc3_.day)
      {
         if(_loc3_.isAttk == 0)
         {
            mcBtn.buttonmc.icon.gotoAndStop(1);
         }
         else
         {
            mcBtn.buttonmc.icon.gotoAndStop(3);
         }
      }
      if(_loc2_ == _loc3_.currDay && _loc3_.aresult == 1)
      {
         mcBtn.buttonmc.icon.gotoAndStop(2);
      }
   }
   
   override protected function onMoonHandler(param1:MoonEvent) : void
   {
      var _loc2_:String = null;
      var _loc3_:WarnBar = null;
      if(mcBtn.buttonmc.icon.currentFrame == 3)
      {
         _loc2_ = "确定花费" + CommonConfig.questionAgainPointTicket + "点券重新冒险";
         _loc3_ = CreateComponent.createWarnBar(_loc2_);
         _loc3_.newAddEventListener("sure",sendMessage);
      }
      else
      {
         sendMessage(null);
      }
   }
   
   private function sendMessage(param1:MoonEvent) : void
   {
      var _loc4_:WarnBar = null;
      var _loc3_:int = index + 1;
      _loc3_ = _loc3_ == 7 ? 0 : _loc3_;
      var _loc2_:Object = {
         "day":_loc3_,
         "type":1
      };
      if(param1 != null)
      {
         _loc4_ = param1.currentTarget as WarnBar;
         _loc4_.newRemoveEventListener("sure",sendMessage);
         _loc2_.type = 2;
      }
      if(mcBtn.buttonmc.icon.currentFrame == 2)
      {
         _loc2_ = null;
      }
      this.newDispatchEvent("START",_loc2_);
   }
   
   override public function dispose() : void
   {
      mcBtn.removeEvent();
      mcBtn.isButtonModel = false;
      mcBtn.newRemoveEventListener("event-down",onMoonHandler);
      super.dispose();
   }
}
