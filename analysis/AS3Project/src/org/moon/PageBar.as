package org.moon
{
   import flash.text.TextField;
   import flash.text.TextFormat;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   
   public class PageBar extends BasicBar
   {
      
      protected static const UP:String = "up";
      
      protected static const DOWN:String = "down";
      
      public static const PREV_PAGE:String = "prevPage";
      
      public static const NEXT_PAGE:String = "nextPage";
      
      protected var buttonUp:BasicButton;
      
      protected var buttonDown:BasicButton;
      
      protected var _currentPage:int = 1;
      
      protected var _totalPage:int = 5;
      
      protected var textField:TextField;
      
      protected var _pageWidth:int = 80;
      
      public function PageBar()
      {
         super();
         modelType = "page";
         initSkin();
      }
      
      protected function initSkin() : void
      {
         buttonUp = new BasicButton();
         buttonDown = new BasicButton();
         buttonDic["up"] = buttonUp;
         buttonDic["down"] = buttonDown;
         buttons.push(buttonUp,buttonDown);
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(param1 == "page-background")
         {
            setBackground(param2,param3);
         }
      }
      
      override protected function render() : void
      {
         var _loc7_:Object = null;
         if(buttonUp.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-page")
               {
                  for(var _loc5_:String in NameList.list[_loc1_])
                  {
                     if(_loc5_.split("-")[1] == "background")
                     {
                        _loc7_ = NameList.list[_loc1_][_loc5_];
                        setBackground(_loc7_,NameList.param[_loc1_][_loc5_]);
                     }
                     else
                     {
                        setSkin(_loc5_,NameList.list[_loc1_][_loc5_],NameList.param[_loc1_][_loc5_]);
                     }
                  }
                  break;
               }
            }
         }
         for each(var _loc3_:BasicButton in buttons)
         {
            this.addChild(_loc3_);
            _loc3_.newAddEventListener("event-up",onMouseHandler);
         }
         this.addChild(background);
         var _loc4_:Number = buttonUp.width;
         var _loc6_:Number = _pageWidth - _loc4_;
         buttonDown.x = _loc6_;
         background.width = _pageWidth - _loc4_ * 2;
         background.x = _loc4_;
         textField = new TextField();
         textField.width = background.width;
         textField.height = background.height;
         textField.x = background.x;
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.color = 16777215;
         _loc2_.align = "center";
         textField.defaultTextFormat = _loc2_;
         this.addChild(textField);
         updatePage();
      }
      
      protected function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         if(_loc2_ == buttonUp)
         {
            if(this._currentPage > 1)
            {
               this._currentPage--;
            }
            this.newDispatchEvent("prevPage",this._currentPage);
         }
         else
         {
            if(this._currentPage < this._totalPage)
            {
               this._currentPage++;
            }
            this.newDispatchEvent("nextPage",this._currentPage);
         }
         updatePage();
      }
      
      protected function updatePage() : void
      {
         buttonIsEnabled(this.buttonUp,true);
         buttonIsEnabled(this.buttonDown,true);
         if(_totalPage <= 1)
         {
            buttonIsEnabled(this.buttonUp,false);
            buttonIsEnabled(this.buttonDown,false);
            this.textField.text = "1/1";
         }
         else
         {
            if(this._currentPage == 1)
            {
               buttonIsEnabled(this.buttonUp,false);
            }
            else if(this._currentPage == this._totalPage)
            {
               buttonIsEnabled(this.buttonDown,false);
            }
            this.textField.text = this._currentPage + "/" + this._totalPage;
         }
      }
      
      protected function buttonIsEnabled(param1:BasicButton, param2:Boolean) : void
      {
         param1.removeEvent();
         if(param2 == true)
         {
            param1.addEvent();
         }
         param1.buttonIsEnabled(param2);
      }
      
      public function get currentPage() : int
      {
         return _currentPage;
      }
      
      public function set currentPage(param1:int) : void
      {
         _currentPage = param1;
      }
      
      public function get totalPage() : int
      {
         return _totalPage;
      }
      
      public function set totalPage(param1:int) : void
      {
         _totalPage = param1;
      }
      
      public function reset() : void
      {
         currentPage = 1;
         updatePage();
      }
      
      public function setTotalPageUpdate(param1:int, param2:int) : void
      {
         totalPage = Math.ceil(param1 / param2);
         currentPage = 1;
      }
      
      public function getCurrentPageArray(param1:Array, param2:int) : Array
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < param2)
         {
            _loc3_ = _loc4_ + (currentPage - 1) * param2;
            if(_loc3_ < param1.length)
            {
               _loc5_.push(param1[_loc3_]);
            }
            _loc4_++;
         }
         return _loc5_;
      }
      
      override public function dispose() : void
      {
         var _loc1_:int = 0;
         if(buttons)
         {
            _loc1_ = 0;
            while(_loc1_ < buttons.length)
            {
               buttons[_loc1_].newRemoveEventListener("event-up",onMouseHandler);
               buttons[_loc1_].dispose();
               buttons[_loc1_] = null;
               _loc1_++;
            }
            buttons.length = 0;
            buttons = null;
         }
         super.dispose();
         textField = null;
         background = null;
      }
   }
}

