package org.moon
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.TimerEvent;
   import flash.text.TextField;
   import flash.utils.Timer;
   import modules.utils.CreateComponent;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicUI;
   import org.moon.utils.NameList;
   
   public class AutoWarnBar extends BasicBar
   {
      
      protected var text:TextField;
      
      protected var timeText:TextField;
      
      protected var timeNum:int;
      
      protected var _barWidth:int = 200;
      
      protected var _barHeight:int = 55;
      
      protected var timer:Timer;
      
      public function AutoWarnBar()
      {
         super();
         modelType = "autowarn";
         initSkin();
      }
      
      private function initSkin() : void
      {
         text = CreateComponent.createTextField(0,0,54,54,"center",24);
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(param1 == "autowarn-background")
         {
            setBackground(param2,param3);
         }
      }
      
      override protected function render() : void
      {
         var _loc4_:Object = null;
         for(var _loc1_:String in NameList.list)
         {
            if(_loc1_ == "model-autowarn")
            {
               for(var _loc2_:String in NameList.list[_loc1_])
               {
                  if(_loc2_.split("-")[1] == "background")
                  {
                     _loc4_ = NameList.list[_loc1_][_loc2_];
                     setBackground(_loc4_,NameList.param[_loc1_][_loc2_]);
                  }
               }
               break;
            }
         }
         background.width = _barWidth;
         background.height = _barHeight;
         this.addChild(background);
         this.addChild(text);
         text.x = background.width - text.width >> 1;
         text.y = background.height - text.height >> 1;
         var _loc5_:Number = this.stage.stageWidth - background.width >> 1;
         var _loc3_:Number = this.stage.stageHeight - background.height >> 1;
         background.x += _loc5_;
         background.y += _loc3_;
         text.x += _loc5_;
         text.y += _loc3_;
      }
      
      public function set label(param1:String) : void
      {
         text.multiline = true;
         text.htmlText = param1;
         _barWidth = text.width + 60;
         _barHeight = text.height + 30;
      }
      
      public function start(param1:int = 3) : void
      {
         if(param1 < 0)
         {
            return;
         }
         removeTimer();
         timeNum = param1;
         timer = new Timer(1000);
         timer.addEventListener("timer",onTimer);
         timer.start();
         updateTime();
      }
      
      private function updateTime() : void
      {
         var _loc1_:int = 0;
         if(timeNum == 1)
         {
            _loc1_ = this.y - 100;
            TweenLite.to(this,1,{
               "y":_loc1_,
               "alpha":0
            });
         }
         if(timeNum > 0)
         {
            timeNum = timeNum - 1;
         }
         else
         {
            this.removeFromParent(true);
         }
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         updateTime();
      }
      
      public function addScreenWall() : void
      {
         var _loc1_:Sprite = BasicUI.getRect(940,590);
         _loc1_.alpha = 0;
         this.addChild(_loc1_);
      }
      
      public function hideTextBg() : void
      {
         background.visible = false;
      }
      
      private function removeTimer() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onTimer);
            timer = null;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         removeTimer();
         text = null;
         background = null;
      }
   }
}

