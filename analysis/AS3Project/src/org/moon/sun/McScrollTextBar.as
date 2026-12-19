package org.moon.sun
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import org.moon.ScrollTextBar;
   import org.moon.basic.BasicButton;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class McScrollTextBar extends ScrollTextBar
   {
      
      private var isStartDrag:Boolean = false;
      
      private var txtNum:int = 0;
      
      public function McScrollTextBar()
      {
         super();
      }
      
      public function addMcItem(param1:McButton, param2:String) : void
      {
         param1.addChild(param1.buttonmc);
         switch(param2)
         {
            case "up":
               buttonUp = param1;
               break;
            case "down":
               buttonDown = param1;
               break;
            case "bar":
               buttonBar = param1;
         }
      }
      
      public function addBody(param1:Scale9Image) : void
      {
         buttonBody.setSkin("scroll-body-over",param1);
         buttonBody.setSkin("scroll-body-down",param1);
         buttonBody.setSkin("scroll-body-up",param1);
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
         buttonBody.setSize(-1,_loc2_);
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
         scrollTextTarget.addEventListener("scroll",onScroll);
         updateButtonBar();
      }
      
      public function resetSize(param1:int) : void
      {
         scrollHeight = param1;
         var _loc2_:Number = _scrollHeight - buttonUp.height * 2;
         buttonBody.setSize(-1,_loc2_);
         buttonDown.y = buttonBody.y + buttonBody.height;
         updateButtonBar();
         if(buttonBar.y + buttonBar.height > buttonDown.y)
         {
            buttonBar.y = buttonDown.y - buttonBar.height;
         }
      }
      
      override public function set scrollTextTarget(param1:TextField) : void
      {
         _scrollTextTarget = param1;
      }
      
      override protected function onMouseUp(param1:MouseEvent) : void
      {
         isStartDrag = false;
         super.onMouseUp(param1);
      }
      
      override protected function contentMoveFree() : void
      {
         isStartDrag = true;
         super.contentMoveFree();
      }
      
      override protected function onScroll(param1:Event) : void
      {
         if(isStartDrag == false)
         {
            super.onScroll(param1);
         }
         if(scrollTextTarget.length != txtNum)
         {
            txtNum = scrollTextTarget.length;
            updateButtonBar();
         }
      }
   }
}

