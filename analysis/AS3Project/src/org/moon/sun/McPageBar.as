package org.moon.sun
{
   import org.moon.PageBar;
   
   public class McPageBar extends PageBar
   {
      
      public function McPageBar()
      {
         super();
      }
      
      override protected function initSkin() : void
      {
      }
      
      public function addMcItem(param1:McButton, param2:String) : void
      {
         var _loc3_:int = int(buttons.length);
         param1.name = "index-" + _loc3_;
         param1.addEvent();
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
      }
      
      override protected function render() : void
      {
      }
      
      override public function set currentPage(param1:int) : void
      {
         _currentPage = param1;
         updatePage();
      }
      
      override public function dispose() : void
      {
         if(buttonUp.buttonmc)
         {
            buttonUp.buttonmc.parent.removeChild(buttonUp.buttonmc);
         }
         if(buttonDown.buttonmc)
         {
            buttonDown.buttonmc.parent.removeChild(buttonDown.buttonmc);
         }
         super.dispose();
      }
   }
}

