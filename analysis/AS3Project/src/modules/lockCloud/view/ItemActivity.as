package modules.lockCloud.view
{
   import flash.events.FocusEvent;
   import flash.text.TextField;
   import modules.utils.CreateComponent;
   
   public class ItemActivity extends ItemBasic
   {
      
      private const KEYNAME:String = "请输入激活码";
      
      public function ItemActivity()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         this.moduleName = "lockCloud";
         mainPanel = getMovieClip("itemActivity");
         this.addChild(mainPanel);
         createText();
      }
      
      private function createText() : void
      {
         cdkeyTxt = CreateComponent.createInputTextField(22,249,182,25,"none",18,15658734);
         cdkeyTxt.text = "请输入激活码";
         cdkeyTxt.maxChars = 15;
         cdkeyTxt.addEventListener("focusIn",onTextIn);
         cdkeyTxt.addEventListener("focusOut",onTextOut);
         this.addChild(cdkeyTxt);
      }
      
      protected function onTextIn(param1:FocusEvent) : void
      {
         setText(cdkeyTxt,"请输入激活码","focusIn");
      }
      
      protected function onTextOut(param1:FocusEvent) : void
      {
         setText(cdkeyTxt,"请输入激活码","focusOut");
      }
      
      private function setText(param1:TextField, param2:String, param3:String) : void
      {
         if(param3 == "focusIn")
         {
            if(param1.text == param2)
            {
               param1.text = "";
            }
         }
         else if(param1.text == "")
         {
            param1.text = param2;
         }
      }
      
      override public function dispose() : void
      {
         cdkeyTxt.removeEventListener("focusIn",onTextIn);
         cdkeyTxt.removeEventListener("focusOut",onTextOut);
         cdkeyTxt = null;
      }
   }
}

