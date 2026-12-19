package org.moon
{
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   
   public class ScrollBar extends BasicBar
   {
      
      public static const UP:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const BODY:String = "body";
      
      public static const BAR:String = "bar";
      
      public static const RIGHT:int = 1;
      
      public static const LEFT:int = -1;
      
      protected var buttonUp:BasicButton;
      
      protected var buttonDown:BasicButton;
      
      protected var buttonBody:BasicButton;
      
      protected var buttonBar:BasicButton;
      
      protected var _scrollTarget:DisplayObject;
      
      protected var maskQuad:Sprite;
      
      protected var scrollBarHeight:Number;
      
      protected var scrollBarMoveHeight:Number;
      
      protected var _moveDistance:int = 10;
      
      protected var waitTimer:int;
      
      protected var timer:Timer;
      
      protected var moveStatc:String;
      
      protected var _scrollHeight:int = 100;
      
      protected var lineBar:Bitmap;
      
      public var isUpdateBarHeight:Boolean = true;
      
      public var isAutoBottom:Boolean = false;
      
      public var offset:int = 0;
      
      private var updateBarTime:Number;
      
      public function ScrollBar()
      {
         super();
         modelType = "scroll";
         initSkin();
      }
      
      private function initSkin() : void
      {
         buttonUp = new BasicButton();
         buttonDown = new BasicButton();
         buttonBody = new BasicButton();
         buttonBar = new BasicButton();
         buttonUp.name = "up";
         buttonDown.name = "down";
         buttonBody.name = "body";
         buttonBar.name = "bar";
         buttonDic["up"] = buttonUp;
         buttonDic["down"] = buttonDown;
         buttonDic["body"] = buttonBody;
         buttonDic["bar"] = buttonBar;
         buttons.push(buttonUp,buttonDown,buttonBody,buttonBar);
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         var _loc6_:Array = param1.split("-");
         var _loc5_:String = _loc6_[1];
         var _loc4_:String = _loc6_[2];
         if(_loc6_[0] == modelType)
         {
            if(_loc4_ == "line")
            {
               lineBar = new Bitmap(param2 as BitmapData);
            }
         }
      }
      
      override protected function render() : void
      {
         if(buttonBar.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-scroll")
               {
                  for(var _loc4_:String in NameList.list[_loc1_])
                  {
                     setSkin(_loc4_,NameList.list[_loc1_][_loc4_],NameList.param[_loc1_][_loc4_]);
                  }
                  break;
               }
            }
         }
         var _loc2_:Number = _scrollHeight - buttonUp.height * 2;
         buttonBody.setSize(buttonBody.width,_loc2_);
         buttonBar.y = buttonBody.y = buttonUp.height;
         buttonDown.y = buttonBody.y + buttonBody.height;
         for each(var _loc3_:BasicButton in buttons)
         {
            this.addChild(_loc3_);
            _loc3_.newAddEventListener("event-up",onMouseHandler);
            _loc3_.newAddEventListener("event-down",onMouseHandler);
         }
         scrollBarHeight = buttonUp.height + buttonBody.height + buttonDown.height;
         scrollBarMoveHeight = buttonBody.height - buttonBar.height;
         if(scrollTarget)
         {
            scrollTarget.x = -1 * scrollTarget.width + offset;
            maskQuad.x = scrollTarget.x;
            this.addChild(scrollTarget);
            scrollTarget.mask = maskQuad;
            this.addChild(maskQuad);
            scrollTarget.addEventListener("mouseOver",onScrollTargetHandler);
            scrollTarget.addEventListener("added",onScrollTargetHandler);
            scrollTarget.addEventListener("removed",onScrollTargetHandler);
         }
         updateButtonBar();
      }
      
      protected function onScrollTargetHandler(param1:Event) : void
      {
         if(param1.target.parent != scrollTarget)
         {
            return;
         }
         if(param1.type == "added" || param1.type == "removed")
         {
            if(isUpdateBarHeight)
            {
               updateBarTime = setTimeout(updateButtonBar,200);
            }
         }
         else
         {
            scrollTarget.addEventListener("mouseWheel",onMouseWheel);
            scrollTarget.addEventListener("mouseOut",onMouseWheel);
         }
      }
      
      protected function onMouseWheel(param1:MouseEvent) : void
      {
         if(param1.type == "mouseWheel")
         {
            if(param1.delta > 0)
            {
               moveUp();
            }
            else
            {
               moveDown();
            }
         }
         else
         {
            scrollTarget.removeEventListener("mouseWheel",onMouseWheel);
            scrollTarget.removeEventListener("mouseOut",onMouseWheel);
         }
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc4_:int = 0;
         if(!buttonBar.visible)
         {
            return;
         }
         var _loc3_:BasicButton = param1.currentTarget as BasicButton;
         if(param1.type == "event-down")
         {
            if(_loc3_.name == "up")
            {
               waitTimer = setTimeout(addTimer,500,"up");
            }
            else if(_loc3_.name == "down")
            {
               waitTimer = setTimeout(addTimer,500,"down");
            }
            else if(_loc3_.name == "bar")
            {
               buttonBar.startDrag(false,new Rectangle(buttonBody.x,buttonBody.y,0,buttonBody.height - buttonBar.height));
               this.stage.addEventListener("mouseMove",onMouseMove);
               for each(var _loc2_:BasicButton in buttons)
               {
                  _loc2_.removeEvent();
               }
            }
         }
         else if(_loc3_.name == "up")
         {
            moveUp();
         }
         else if(_loc3_.name == "down")
         {
            moveDown();
         }
         else if(_loc3_.name == "body")
         {
            _loc4_ = this.mouseY;
            if(_loc4_ < buttonBar.y)
            {
               buttonBar.y = _loc4_;
            }
            else
            {
               buttonBar.y = _loc4_ - buttonBar.height;
            }
            contentMoveFree();
         }
         this.stage.addEventListener("mouseUp",onMouseUp);
      }
      
      private function addTimer(param1:String) : void
      {
         moveStatc = param1;
         removeTimer();
         timer = new Timer(100);
         timer.addEventListener("timer",onEnterFrame);
         timer.start();
      }
      
      private function removeTimer() : void
      {
         if(timer)
         {
            timer.stop();
            timer.removeEventListener("timer",onEnterFrame);
            timer = null;
         }
      }
      
      protected function onEnterFrame(param1:TimerEvent) : void
      {
         if(moveStatc == "up")
         {
            moveUp();
         }
         else
         {
            moveDown();
         }
      }
      
      protected function moveUp() : void
      {
         if(buttonBar.y > buttonUp.height)
         {
            buttonBar.y -= _moveDistance;
            if(buttonBar.y <= buttonUp.height)
            {
               buttonBar.y = buttonUp.height;
               removeTimer();
            }
            contentMoveFree();
         }
      }
      
      protected function moveDown() : void
      {
         if(buttonBar.y + buttonBar.height < buttonDown.y)
         {
            buttonBar.y += _moveDistance;
            if(buttonBar.y + buttonBar.height >= buttonDown.y)
            {
               buttonBar.y = buttonDown.y - buttonBar.height;
               removeTimer();
            }
            contentMoveFree();
         }
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         maskQuad = new Sprite();
         maskQuad.graphics.beginFill(0);
         maskQuad.graphics.drawRect(0,0,param1,param2);
         maskQuad.graphics.endFill();
         scrollHeight = param2;
      }
      
      protected function onMouseUp(param1:MouseEvent) : void
      {
         buttonBar.stopDrag();
         buttonBar.currentStatc = "button-up";
         this.stage.removeEventListener("mouseUp",onMouseUp);
         this.stage.removeEventListener("mouseMove",onMouseMove);
         for each(var _loc2_:BasicButton in buttons)
         {
            _loc2_.addEvent();
         }
         clearTimeout(waitTimer);
         removeTimer();
      }
      
      protected function onMouseMove(param1:MouseEvent) : void
      {
         contentMoveFree();
      }
      
      protected function contentMoveFree() : void
      {
         var _loc1_:int = 0;
         var _loc2_:Number = NaN;
         if(scrollTarget)
         {
            _loc1_ = scrollTargetHeith - scrollBarHeight;
            _loc2_ = (buttonBar.y - buttonUp.height) / scrollBarMoveHeight;
            scrollTarget.y = 0 - _loc2_ * _loc1_;
         }
      }
      
      public function updateButtonBar() : void
      {
         var _loc5_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc3_:Boolean = false;
         var _loc1_:Boolean = false;
         if(!scrollTarget)
         {
            return;
         }
         var _loc2_:int = scrollTargetHeith - buttonUp.height * 2;
         if(_loc2_ <= buttonBody.height)
         {
            buttonBar.y = buttonUp.height;
            contentMoveFree();
            buttonBar.visible = false;
            return;
         }
         buttonBar.visible = true;
         var _loc6_:Number = buttonBody.height / _loc2_ * buttonBody.height;
         buttonBar.setSize(buttonBar.width,_loc6_);
         scrollBarMoveHeight = buttonBody.height - buttonBar.height;
         if(lineBar)
         {
            _loc5_ = buttonBar.width - lineBar.width >> 1;
            _loc4_ = buttonBar.height - lineBar.height >> 1;
            buttonBar.addIcon(lineBar,_loc5_,_loc4_);
         }
         if(scrollTarget)
         {
            _loc3_ = buttonBar.y + buttonBar.height > buttonDown.y;
            _loc1_ = scrollTarget.y + scrollTarget.height < _scrollHeight;
            if(_loc3_ || _loc1_)
            {
               buttonBar.y = buttonDown.y - buttonBar.height;
               scrollTarget.y = _scrollHeight - scrollTarget.height;
            }
            if(isAutoBottom)
            {
               updateBottom();
            }
         }
      }
      
      protected function get scrollTargetHeith() : Number
      {
         return scrollTarget.height;
      }
      
      public function get scrollTarget() : DisplayObject
      {
         return _scrollTarget;
      }
      
      public function set scrollTarget(param1:DisplayObject) : void
      {
         _scrollTarget = param1;
      }
      
      public function get scrollHeight() : int
      {
         return _scrollHeight;
      }
      
      public function set scrollHeight(param1:int) : void
      {
         _scrollHeight = param1;
      }
      
      protected function updateBottom() : void
      {
         buttonBar.y = buttonDown.y - buttonBar.height;
         contentMoveFree();
      }
      
      override public function dispose() : void
      {
         clearTimeout(waitTimer);
         clearTimeout(updateBarTime);
         removeTimer();
         if(this.stage)
         {
            this.stage.removeEventListener("mouseUp",onMouseUp);
            this.stage.removeEventListener("mouseMove",onMouseMove);
         }
         for each(var _loc1_:BasicButton in buttons)
         {
            _loc1_.newRemoveEventListener("event-up",onMouseHandler);
            _loc1_.newRemoveEventListener("event-down",onMouseHandler);
            _loc1_.dispose();
            _loc1_ = null;
         }
         if(scrollTarget)
         {
            scrollTarget.removeEventListener("mouseWheel",onMouseWheel);
            scrollTarget.removeEventListener("mouseOut",onMouseWheel);
            scrollTarget.removeEventListener("added",onScrollTargetHandler);
            scrollTarget.removeEventListener("removed",onScrollTargetHandler);
            scrollTarget.removeEventListener("mouseOver",onScrollTargetHandler);
            scrollTarget = null;
         }
         buttons.length = 0;
         buttons = null;
         buttonUp = null;
         buttonDown = null;
         buttonBody = null;
         buttonBar = null;
         buttonDic = null;
         super.dispose();
      }
   }
}

