package org.moon
{
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   
   public class TabBar extends BasicBar
   {
      
      protected var _tabbarIndex:int;
      
      public function TabBar()
      {
         super();
      }
      
      public function addItem(param1:BasicButton) : void
      {
         var _loc2_:BasicButton = param1;
         var _loc3_:int = int(buttons.length);
         _loc2_.name = "index-" + _loc3_;
         this.addChild(_loc2_);
         if(_loc3_ > 0)
         {
            _loc2_.x = buttons[_loc3_ - 1].x + buttons[_loc3_ - 1].width + gad;
         }
         _loc2_.newAddEventListener("event-up",onHandlerEvent);
         buttons.push(_loc2_);
      }
      
      protected function onHandlerEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         selectButton(buttons.indexOf(_loc2_));
      }
      
      protected function selectButton(param1:int) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BasicButton = null;
         if(param1 >= buttons.length)
         {
            trace("====================索引超过========================");
            return;
         }
         _loc3_ = 0;
         while(_loc3_ < buttons.length)
         {
            buttons[_loc3_].removeEvent();
            buttons[_loc3_].addEvent();
            buttons[_loc3_].isButtonModel = true;
            buttons[_loc3_].currentStatc = "button-up";
            _loc3_++;
         }
         if(param1 >= 0)
         {
            _loc2_ = buttons[param1];
            _loc2_.removeEvent();
            _loc2_.isButtonModel = false;
            _loc2_.currentStatc = "button-down";
            _tabbarIndex = int(_loc2_.name.split("-")[1]);
            this.newDispatchEvent("change",this.tabbarIndex);
         }
      }
      
      public function get tabbarIndex() : int
      {
         return _tabbarIndex;
      }
      
      public function set tabbarIndex(param1:int) : void
      {
         _tabbarIndex = param1;
         if(buttons.length > 0)
         {
            selectButton(_tabbarIndex);
         }
         else
         {
            this.newDispatchEvent("change",0);
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:BasicButton = null;
         var _loc2_:int = 0;
         if(buttons)
         {
            _loc2_ = 0;
            while(_loc2_ < buttons.length)
            {
               _loc1_ = buttons[_loc2_];
               if(_loc1_.buttonmc)
               {
                  if(_loc1_.buttonmc.parent)
                  {
                     _loc1_.buttonmc.parent.removeChild(_loc1_.buttonmc);
                  }
               }
               _loc1_.newRemoveEventListener("event-up",onHandlerEvent);
               _loc1_.dispose();
               _loc1_ = null;
               _loc2_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         super.dispose();
      }
   }
}

