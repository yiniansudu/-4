package org.moon.sun
{
   import flash.events.MouseEvent;
   
   public class McCheckBox extends McButton
   {
      
      protected var _index:int = 0;
      
      public function McCheckBox()
      {
         super();
      }
      
      public function setStatc() : void
      {
         if(_index == 0)
         {
            currentStatc = "button-up";
         }
         else
         {
            currentStatc = "button-down";
         }
      }
      
      override protected function onMouseHanlder(param1:MouseEvent) : void
      {
         this.removeSkinAll();
         this.removeEventListener("mouseOver",onMouseHanlder);
         switch(param1.type)
         {
            case "mouseOver":
               setStatc();
               this.newDispatchEvent("event-over");
               break;
            case "mouseOut":
               setStatc();
               this.addEventListener("mouseOver",onMouseHanlder);
               this.newDispatchEvent("event-out");
               break;
            case "mouseDown":
               currentStatc = "button-down";
               _index = _index == 0 ? 1 : 0;
               this.newDispatchEvent("event-down");
               break;
            case "mouseUp":
               setStatc();
               this.addEventListener("mouseOver",onMouseHanlder);
               this.newDispatchEvent("event-up");
         }
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         if(param1 < 0)
         {
            param1 = 0;
         }
         else if(param1 > 1)
         {
            param1 = 1;
         }
         _index = param1;
         setStatc();
      }
   }
}

