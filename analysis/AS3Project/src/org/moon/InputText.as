package org.moon
{
   import flash.events.FocusEvent;
   import flash.text.TextField;
   import org.moon.basic.BasicContent;
   
   public class InputText extends BasicContent
   {
      
      private var text:TextField;
      
      private var color:uint;
      
      private var originValue:String;
      
      private var originColor:uint;
      
      public function InputText(param1:int, param2:int, param3:int, param4:int, param5:String = "none", param6:int = 14, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0)
      {
         super();
         this.color = param7;
         text = TextManager.createInputTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9);
         this.addChild(text);
         text.addEventListener("focusIn",onTextIn);
         text.addEventListener("focusOut",onTextOut);
      }
      
      public function setOrigin(param1:String, param2:uint = 6233605) : void
      {
         originValue = param1;
         originColor = param2;
         onTextOut(null);
      }
      
      protected function onTextIn(param1:FocusEvent) : void
      {
         if(text.text == originValue)
         {
            text.text = "";
            text.textColor = color;
         }
      }
      
      protected function onTextOut(param1:FocusEvent) : void
      {
         if(text.text == "")
         {
            text.text = originValue;
            text.textColor = originColor;
         }
         this.newDispatchEvent("change",text.text);
      }
      
      public function set maxChars(param1:int) : void
      {
         text.maxChars = param1;
      }
      
      public function set restrict(param1:String) : void
      {
         text.restrict = param1;
      }
      
      public function set value(param1:String) : void
      {
         text.text = param1;
         text.textColor = color;
      }
      
      public function get value() : String
      {
         return text.text;
      }
      
      public function get hasEmpty() : Boolean
      {
         return text.text == "" || text.text == originValue;
      }
      
      public function setNoInput() : void
      {
         text.selectable = false;
         text.mouseEnabled = false;
      }
      
      public function set wordWrap(param1:Boolean) : void
      {
         text.wordWrap = param1;
      }
      
      public function set multiline(param1:Boolean) : void
      {
         text.multiline = param1;
      }
      
      override public function dispose() : void
      {
         if(text)
         {
            text.removeEventListener("focusIn",onTextIn);
            text.removeEventListener("focusOut",onTextOut);
            this.removeChild(text);
            text = null;
         }
      }
   }
}

