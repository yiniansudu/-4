package org.moon.sun
{
   public class McRLPageBar extends McNumberBar
   {
      
      public function McRLPageBar()
      {
         super();
      }
      
      override public function addMcItem(param1:McButton, param2:String) : void
      {
         var _loc3_:int = int(buttons.length);
         param1.name = "index-" + _loc3_;
         param1.addEvent();
         param1.isButtonModel = true;
         param1.newAddEventListener("event-up",onMouseHandler);
         buttons.push(param1);
         if(param2 == "add")
         {
            buttonDown = param1;
            buttonDic["down"] = buttonDown;
         }
         else
         {
            buttonUp = param1;
            buttonDic["up"] = buttonUp;
         }
      }
      
      override protected function updatePage() : void
      {
         buttonIsEnabled(this.buttonUp,true);
         buttonIsEnabled(this.buttonDown,true);
         if(_totalPage <= 1)
         {
            buttonIsEnabled(this.buttonUp,false);
            buttonIsEnabled(this.buttonDown,false);
         }
         else if(this._currentPage == 1)
         {
            buttonIsEnabled(this.buttonUp,false);
         }
         else if(this._currentPage == this._totalPage)
         {
            buttonIsEnabled(this.buttonDown,false);
         }
         this.newDispatchEvent("chage",this._currentPage);
      }
      
      public function initBtnRight() : void
      {
         if(this._currentPage == 1)
         {
            buttonIsEnabled(this.buttonUp,false);
         }
         if(this._totalPage < 2 || this._totalPage == this._currentPage)
         {
            buttonIsEnabled(this.buttonDown,false);
         }
      }
   }
}

