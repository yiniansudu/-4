package org.moon
{
   import flash.events.Event;
   import flash.text.TextField;
   
   public class ScrollTextBar extends ScrollBar
   {
      
      protected var _scrollTextTarget:TextField;
      
      public var textSeat:String = "left";
      
      public function ScrollTextBar()
      {
         super();
      }
      
      override protected function render() : void
      {
         super.render();
         if(scrollTextTarget)
         {
            if(textSeat == "left")
            {
               scrollTextTarget.x = -1 * scrollTextTarget.width;
            }
            else
            {
               scrollTextTarget.x = buttonBody.width;
            }
            scrollTextTarget.addEventListener("scroll",onScroll);
            scrollTextTarget.addEventListener("change",onTextChange);
            this.addChild(scrollTextTarget);
         }
         updateButtonBar();
      }
      
      protected function onTextChange(param1:Event) : void
      {
         updateButtonBar();
      }
      
      protected function onScroll(param1:Event) : void
      {
         var _loc2_:int = scrollTextTarget.maxScrollV;
         var _loc3_:Number = (scrollTextTarget.scrollV == 1 ? 0 : scrollTextTarget.scrollV) / _loc2_;
         buttonBar.y = scrollBarMoveHeight * _loc3_ + buttonUp.height;
      }
      
      override protected function contentMoveFree() : void
      {
         var _loc1_:int = scrollTextTarget.maxScrollV;
         var _loc2_:Number = (buttonBar.y - buttonUp.height) / scrollBarMoveHeight;
         scrollTextTarget.scrollV = _loc2_ * _loc1_;
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         if(scrollTextTarget)
         {
            scrollTextTarget.width = param1;
            scrollTextTarget.height = param2;
         }
         scrollHeight = param2;
      }
      
      override protected function get scrollTargetHeith() : Number
      {
         return scrollTextTarget.textHeight;
      }
      
      public function get scrollTextTarget() : TextField
      {
         return _scrollTextTarget;
      }
      
      public function set scrollTextTarget(param1:TextField) : void
      {
         _scrollTextTarget = param1;
         _scrollTextTarget.multiline = true;
         _scrollTextTarget.wordWrap = true;
      }
      
      override public function dispose() : void
      {
         if(_scrollTextTarget)
         {
            _scrollTextTarget.removeEventListener("scroll",onScroll);
            _scrollTextTarget.removeEventListener("change",onTextChange);
            if(this.contains(_scrollTextTarget))
            {
               this.removeChild(_scrollTextTarget);
            }
            _scrollTextTarget = null;
         }
         super.dispose();
      }
   }
}

