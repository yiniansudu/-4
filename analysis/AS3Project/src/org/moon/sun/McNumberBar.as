package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import org.moon.NumberBar;
   
   public class McNumberBar extends NumberBar
   {
      
      public function McNumberBar()
      {
         super();
      }
      
      override protected function initSkin() : void
      {
      }
      
      public function setMcButton(param1:MovieClip, param2:MovieClip, param3:int, param4:int) : void
      {
         var _loc6_:McButton = new McButton();
         _loc6_.buttonmc = param1;
         var _loc5_:McButton = new McButton();
         _loc5_.buttonmc = param2;
         this.addMcItem(_loc6_,"remove");
         this.addMcItem(_loc5_,"add");
         this.maxValue = param3;
         this.totalPage = param4;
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
      
      public function addTextItem(param1:TextField) : void
      {
         param1.restrict = "0-9";
         textField = param1;
         textField.addEventListener("change",onTextChange);
      }
      
      public function setTextEmpay() : void
      {
         addTextItem(new TextField());
      }
      
      public function setCurrPage(param1:int) : void
      {
         currentPage = param1;
         textField.text = String(param1);
         updatePage();
      }
      
      public function removeButtonmc() : void
      {
         if(buttonUp.buttonmc)
         {
            buttonUp.buttonmc.parent.removeChild(buttonUp.buttonmc);
            buttonUp.buttonmc = null;
         }
         if(buttonDown.buttonmc)
         {
            buttonDown.buttonmc.parent.removeChild(buttonDown.buttonmc);
            buttonDown.buttonmc = null;
         }
      }
      
      public function allButtonIsEnabled(param1:Boolean) : void
      {
         buttonUp.buttonIsEnabled(param1);
         buttonDown.buttonIsEnabled(param1);
      }
      
      override protected function render() : void
      {
      }
   }
}

