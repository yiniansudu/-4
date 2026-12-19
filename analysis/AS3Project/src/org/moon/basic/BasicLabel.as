package org.moon.basic
{
   import flash.filters.GlowFilter;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import modules.utils.MaterialManager;
   
   public class BasicLabel extends BasicContent
   {
      
      private var _textField:TextField;
      
      private var _text:String;
      
      private var _size:int = 14;
      
      private var _color:uint = 16777215;
      
      public function BasicLabel(param1:int = 14, param2:String = "left")
      {
         super();
         var _loc3_:Class = MaterialManager.getIns().getClass("Font1");
         Font.registerFont(_loc3_);
         _size = param1;
         createText();
      }
      
      private function createText() : void
      {
         if(_textField)
         {
            this.removeChild(_textField);
            _textField = null;
         }
         _textField = new TextField();
         _textField.selectable = false;
         _textField.mouseEnabled = false;
         _textField.autoSize = "left";
         _textField.embedFonts = true;
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.font = "FZCuYuan-M03S";
         _loc2_.size = _size;
         _loc2_.color = _color;
         _textField.defaultTextFormat = _loc2_;
         var _loc1_:GlowFilter = new GlowFilter(0,1,3,3,4);
         _textField.filters = [_loc1_];
         this.addChild(_textField);
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
         createText();
      }
      
      public function get text() : String
      {
         return _text == null ? _textField.text : _text;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
         _textField.text = param1;
         this.newDispatchEvent("change");
      }
      
      public function set size(param1:int) : void
      {
         var _loc2_:TextFormat = new TextFormat();
         _loc2_.font = "FZCuYuan-M03S";
         _loc2_.size = param1;
         _textField.setTextFormat(_loc2_);
      }
      
      public function get textWidth() : Number
      {
         return _textField.textWidth;
      }
      
      public function get textField() : TextField
      {
         return _textField;
      }
   }
}

