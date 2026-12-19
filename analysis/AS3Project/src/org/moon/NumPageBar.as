package org.moon
{
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicContent;
   import org.moon.event.MoonEvent;
   
   public class NumPageBar extends BasicContent
   {
      
      public static const UP:int = 1;
      
      public static const DOWN:int = 2;
      
      public static const NUM:int = 3;
      
      public static const PREV_PAGE:String = "prevPage";
      
      public static const NEXT_PAGE:String = "nextPage";
      
      private var buttons:Vector.<BasicButton> = new Vector.<BasicButton>();
      
      private var buttonUp:BasicButton;
      
      private var buttonDown:BasicButton;
      
      private var _gad:int = 5;
      
      private var index:int = 0;
      
      private var currentNum:int = 0;
      
      private var showNum:int;
      
      protected var _totalPage:int;
      
      protected var _currentPage:int;
      
      public function NumPageBar()
      {
         super();
      }
      
      public function addItem(param1:BasicButton, param2:int = 1) : void
      {
         var _loc3_:int = int(buttons.length);
         if(param2 == 3)
         {
            param1.name = "number-" + index;
            index = index + 1;
            buttons.push(param1);
         }
         else
         {
            param1.name = "button-" + param2;
            if(param2 == 1)
            {
               buttonUp = param1;
            }
            else
            {
               buttonDown = param1;
            }
         }
         param1.newAddEventListener("event-up",onHandlerEvent);
         param1.addEvent();
         param1.isButtonModel = true;
      }
      
      public function addToContainer(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         var _loc3_:BasicButton = null;
         this.showNum = param1;
         this._totalPage = param2;
         _currentPage = 0;
         this.addChild(buttonUp);
         this.addChild(buttonDown);
         _loc4_ = 0;
         while(_loc4_ < buttons.length)
         {
            _loc3_ = buttons[_loc4_];
            this.addChild(_loc3_);
            _loc3_.x = buttonUp.width + gad + (_loc3_.width + gad) * _loc4_;
            _loc3_.y = buttonUp.height - _loc3_.height >> 1;
            _loc3_.buttonmc.mouseChildren = false;
            _loc3_.buttonmc.text.text = String(_loc4_ + 1);
            _loc4_++;
         }
         buttonDown.x = _loc3_.x + _loc3_.width + gad;
         buttonUp.buttonIsEnabled(false);
         selectButton(0);
      }
      
      private function onHandlerEvent(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         if(_loc2_.name.split("-")[0] == "button")
         {
            if(_loc2_ == buttonUp)
            {
               if(this._currentPage > 0)
               {
                  this._currentPage--;
               }
               this.newDispatchEvent("prevPage",this._currentPage);
            }
            else
            {
               if(this._currentPage < this._totalPage - 1)
               {
                  this._currentPage++;
               }
               this.newDispatchEvent("nextPage",this._currentPage);
            }
            updatePage();
            selectButton(_currentPage);
         }
         else
         {
            selectButton(int(_loc2_.name.split("-")[1]));
         }
      }
      
      private function updatePage() : void
      {
         buttonUp.buttonIsEnabled(true);
         buttonDown.buttonIsEnabled(true);
         if(_totalPage <= 1)
         {
            buttonUp.buttonIsEnabled(false);
            buttonDown.buttonIsEnabled(false);
         }
         else if(this._currentPage == 0)
         {
            buttonUp.buttonIsEnabled(false);
         }
         else if(this._currentPage == this._totalPage - 1)
         {
            buttonDown.buttonIsEnabled(false);
         }
      }
      
      protected function selectButton(param1:int) : void
      {
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc2_:BasicButton = null;
         _currentPage = param1;
         updatePage();
         var _loc4_:int = Math.ceil(showNum / 2);
         var _loc3_:int = _currentPage + 1;
         _loc6_ = 0;
         while(_loc6_ < showNum)
         {
            _loc2_ = buttons[_loc6_];
            if(_loc3_ < _loc4_)
            {
               _loc5_ = String(_loc6_ + 1);
            }
            else if(_loc3_ > _totalPage - _loc4_)
            {
               _loc5_ = String(_totalPage - showNum + _loc6_ + 1);
            }
            else
            {
               _loc5_ = String(_loc3_ - _loc4_ + _loc6_ + 1);
            }
            buttons[_loc6_].buttonmc.text.text = _loc5_;
            buttons[_loc6_].name = "number-" + (int(int(_loc5_) - 1));
            buttons[_loc6_].removeEvent();
            buttons[_loc6_].addEvent();
            buttons[_loc6_].isButtonModel = true;
            buttons[_loc6_].buttonmc.gotoAndStop(1);
            _loc6_++;
         }
         if(_loc3_ < _loc4_)
         {
            _loc2_ = buttons[_loc3_ - 1];
         }
         else if(_loc3_ > _totalPage - _loc4_)
         {
            _loc2_ = buttons[showNum - (_totalPage - _loc3_) - 1];
         }
         else
         {
            _loc2_ = buttons[_loc4_ - 1];
         }
         _loc2_.removeEvent();
         _loc2_.isButtonModel = false;
         _loc2_.buttonmc.gotoAndStop(3);
         this.newDispatchEvent("change",this._currentPage);
      }
      
      public function getCurrentPageArray(param1:Array, param2:int) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_ = _loc4_ + currentPage * param2;
            if(_loc3_ < param1.length)
            {
               _loc5_.push(param1[_loc3_]);
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      public function get gad() : int
      {
         return _gad;
      }
      
      public function set gad(param1:int) : void
      {
         _gad = param1;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < buttons.length)
         {
            buttons[_loc1_].dispose();
            buttons[_loc1_] = null;
            _loc1_++;
         }
         buttons.length = 0;
         buttons = null;
      }
      
      public function get currentPage() : int
      {
         return _currentPage;
      }
      
      public function set currentPage(param1:int) : void
      {
         selectButton(param1);
      }
   }
}

