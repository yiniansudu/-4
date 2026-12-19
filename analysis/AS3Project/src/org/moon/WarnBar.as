package org.moon
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   import modules.utils.CreateComponent;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicUI;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class WarnBar extends BasicBar
   {
      
      public static const CANCEL:String = "cancel";
      
      public static const SURE:String = "sure";
      
      protected var buttonCancel:BasicButton;
      
      protected var buttonSure:BasicButton;
      
      protected var _barWidth:int = 250;
      
      protected var _barHeight:int = 180;
      
      protected var text:TextField;
      
      protected var tips:TextField;
      
      protected var input:TextField;
      
      public var sureContent:String = "";
      
      public var isShowTips:Boolean;
      
      public var backFunction:Function;
      
      public var cancelFunction:Function;
      
      private var txtTime:TextField;
      
      private var timer:Timer;
      
      private var time:int;
      
      public function WarnBar()
      {
         super();
         modelType = "warn";
         addScreenWall();
         initSkin();
      }
      
      private function initSkin() : void
      {
         text = CreateComponent.createTextField(0,0,140,40,"center",24);
         tips = CreateComponent.createTextField(0,0,140,40,"center",18,8279074,false);
         buttonCancel = new BasicButton();
         buttonSure = new BasicButton();
         buttonDic["cancel"] = buttonCancel;
         buttonDic["sure"] = buttonSure;
         buttons.push(buttonSure,buttonCancel);
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(param1 == "warn-background")
         {
            setBackground(param2,param3);
         }
      }
      
      override protected function render() : void
      {
         var _loc6_:Object = null;
         if(buttonCancel.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-warn")
               {
                  for(var _loc4_:String in NameList.list[_loc1_])
                  {
                     if(_loc4_.split("-")[1] == "background")
                     {
                        _loc6_ = NameList.list[_loc1_][_loc4_];
                        setBackground(_loc6_,NameList.param[_loc1_][_loc4_]);
                     }
                     else
                     {
                        setSkin(_loc4_,NameList.list[_loc1_][_loc4_],NameList.param[_loc1_][_loc4_]);
                     }
                  }
                  break;
               }
            }
         }
         buttonCancel.name = "cancel";
         buttonSure.name = "sure";
         this.addChildAt(background,0);
         this.addChild(text);
         background.width = _barWidth;
         background.height = _barHeight;
         text.x = background.width - text.width >> 1;
         text.y = 40;
         var _loc8_:int = 0;
         var _loc3_:Number = background.width >> 1;
         var _loc7_:Number = this.stage.stageWidth - background.width >> 1;
         var _loc5_:Number = this.stage.stageHeight - background.height >> 1;
         for each(var _loc2_:BasicButton in buttons)
         {
            this.addChild(_loc2_);
            _loc2_.x = (_loc3_ - _loc2_.width) / 2 + _loc3_ * _loc8_++;
            _loc2_.y = _barHeight - _loc2_.height - 40;
            _loc2_.newAddEventListener("event-click",onMouseHandler);
            _loc2_.x += _loc7_;
            _loc2_.y += _loc5_;
         }
         background.x += _loc7_;
         background.y += _loc5_;
         text.x += _loc7_;
         text.y += _loc5_;
         if(isShowTips)
         {
            setTipsPoint();
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         if(_loc2_.name == "cancel")
         {
            this.newDispatchEvent("cancel");
            callBackCancel();
         }
         else if(sureContent == "")
         {
            this.newDispatchEvent("sure");
            callBack();
         }
         else
         {
            if(sureContent != input.text)
            {
               return;
            }
            this.newDispatchEvent("sure");
            callBack();
         }
         this.removeFromParent(true);
      }
      
      public function set label(param1:String) : void
      {
         text.multiline = true;
         text.autoSize = "center";
         text.htmlText = param1;
         if(_barWidth < text.width)
         {
            _barWidth = text.width + 60;
         }
         if(text.height > 80)
         {
            _barHeight = text.height + 120;
         }
         if(_barWidth < 260)
         {
            _barWidth = 290;
         }
      }
      
      public function setTipsPoint() : void
      {
         this.addChild(tips);
         tips.text = "适度消费，理性娱乐";
         tips.x = text.x + (text.width - tips.width) / 2;
         tips.y = text.y + text.height;
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         _barWidth = param1;
         _barHeight = param2;
         background.width = param1;
         background.height = param2;
         background.x = this.stage.stageWidth - background.width >> 1;
         background.y = this.stage.stageHeight - background.height >> 1;
         text.y = background.x - 30;
      }
      
      public function setInput(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:Scale9Image = new Scale9Image(MaterialManager.getIns().getBitmap("input_bg"));
         this.addChild(_loc5_);
         _loc5_.x = param1;
         _loc5_.y = param2;
         _loc5_.width = param3;
         input = CreateComponent.createTextField(param1 + 10,param2 + 5,param3,35,"none",20);
         input.selectable = true;
         input.mouseEnabled = true;
         input.type = "input";
         input.maxChars = 4;
         input.addEventListener("change",onChange);
         this.addChild(input);
         buttonSure.buttonIsEnabled(false);
         for each(var _loc4_:BasicButton in buttons)
         {
            _loc4_.y = _loc5_.y + 60;
         }
      }
      
      public function getButtonCancel() : BasicButton
      {
         return buttonCancel;
      }
      
      public function getButtonSure() : BasicButton
      {
         return buttonSure;
      }
      
      public function onlyShowSureBtn() : void
      {
         buttonCancel.visible = false;
         buttonSure.x = (940 - buttonSure.width) / 2;
      }
      
      public function changeLayout(param1:Object) : void
      {
         if(param1.w)
         {
            background.width = param1.w;
            background.x = this.stage.stageWidth - background.width >> 1;
         }
         if(param1.h)
         {
            background.height = param1.h;
            background.y = this.stage.stageHeight - background.height >> 1;
         }
         if(param1.sy)
         {
            buttonSure.y += param1.sy;
         }
      }
      
      private function onChange(param1:Event) : void
      {
         if(input.text == sureContent)
         {
            buttonSure.buttonIsEnabled(true);
         }
         else
         {
            buttonSure.buttonIsEnabled(false);
         }
      }
      
      private function addScreenWall() : void
      {
         var _loc1_:Sprite = BasicUI.getRect(940,590);
         _loc1_.alpha = 0;
         this.addChild(_loc1_);
      }
      
      public function setDownTime(param1:int) : void
      {
         this.time = param1;
         txtTime = CreateComponent.createInputTextField(0,0,100,20,"left");
         txtTime.text = "(" + param1 + "秒" + ")";
         timer = new Timer(1000,param1);
         timer.addEventListener("timer",onTimer);
         timer.start();
         if(buttonCancel)
         {
            txtTime.x = buttonCancel.x + buttonCancel.width;
            txtTime.y = buttonCancel.y + 7;
            this.addChild(txtTime);
         }
      }
      
      protected function onTimer(param1:TimerEvent) : void
      {
         time = time - 1;
         txtTime.text = "(" + time + "秒" + ")";
         if(time == 0)
         {
            timer.removeEventListener("timer",onTimer);
            this.newDispatchEvent("cancel");
            this.removeFromParent(true);
         }
      }
      
      private function callBack() : void
      {
         if(Boolean(backFunction))
         {
            backFunction();
         }
      }
      
      private function callBackCancel() : void
      {
         if(Boolean(cancelFunction))
         {
            cancelFunction();
         }
      }
      
      public function setOtherData(param1:Object) : void
      {
         var _loc2_:TextFormat = null;
         if(param1.fontSize)
         {
            _loc2_ = new TextFormat();
            _loc2_.size = param1.fontSize;
            text.setTextFormat(_loc2_);
         }
         if(param1.offx)
         {
            text.x += param1.offx;
         }
      }
      
      public function getTextX() : int
      {
         return text.x;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(buttons)
         {
            _loc1_ = 0;
            while(_loc1_ < buttons.length)
            {
               buttons[_loc1_].newRemoveEventListener("event-click",onMouseHandler);
               buttons[_loc1_].dispose();
               buttons[_loc1_] = null;
               _loc1_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         if(input)
         {
            input.removeEventListener("change",onChange);
            input = null;
         }
         if(timer)
         {
            timer.removeEventListener("timer",onTimer);
            timer = null;
            if(this.contains(txtTime))
            {
               this.removeChild(txtTime);
            }
            txtTime = null;
         }
         super.dispose();
         text = null;
         background = null;
      }
   }
}

