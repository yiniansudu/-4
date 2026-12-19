package modules.personList.view
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.FocusEvent;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import modules.utils.CreateComponent;
   
   public class PersonSearchView extends BasicView
   {
      
      private var _noteTxt:TextField;
      
      private const NOTE:String = "请输入名字";
      
      public function PersonSearchView(param1:MovieClip)
      {
         super();
         mainPanel = param1;
         param1.visible = false;
         createText();
      }
      
      public function get view() : MovieClip
      {
         return mainPanel;
      }
      
      private function createText() : void
      {
         _noteTxt = CreateComponent.createInputTextField(17,3,115,22,"left",14);
         _noteTxt.maxChars = 10;
         mainPanel.addChild(_noteTxt);
         _noteTxt.text = "请输入名字";
         _noteTxt.addEventListener("focusIn",onTextIn);
         _noteTxt.addEventListener("focusOut",onTextOut);
      }
      
      protected function onTextIn(param1:FocusEvent) : void
      {
         var _loc2_:TextField = param1.currentTarget as TextField;
         _loc2_.alpha = 1;
         setText(_loc2_,_noteTxt,"请输入名字","focusIn");
      }
      
      protected function onTextOut(param1:FocusEvent) : void
      {
         var _loc2_:TextField = param1.currentTarget as TextField;
         setText(_loc2_,_noteTxt,"请输入名字","focusOut");
      }
      
      private function setText(param1:TextField, param2:TextField, param3:String, param4:String) : void
      {
         if(param4 == "focusIn")
         {
            if(param1 == param2)
            {
               if(param1.text == param3)
               {
                  param1.text = "";
               }
            }
         }
         else if(param1 == param2)
         {
            if(param1.text == "")
            {
               param1.text = param3;
            }
         }
      }
      
      public function result() : Boolean
      {
         if(_noteTxt.text == "" || _noteTxt.text == "请输入名字")
         {
            return false;
         }
         return true;
      }
      
      public function get btnSearch() : SimpleButton
      {
         return getBtn("btn_find");
      }
      
      public function get btnReturn() : SimpleButton
      {
         return getBtn("btn_return");
      }
      
      override public function get name() : String
      {
         return _noteTxt.text;
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

