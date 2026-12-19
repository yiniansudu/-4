package org.moon
{
   import flash.filters.GlowFilter;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   
   public class TextManager
   {
      
      public static var fontName:String = "Font1";
      
      public static var fonts:Dictionary = new Dictionary();
      
      public function TextManager()
      {
         super();
      }
      
      public static function basicValue(param1:String) : String
      {
         return "<font color=\'##5F1E05\'>" + param1 + "</font>";
      }
      
      public static function addValue(param1:String) : String
      {
         return "<font color=\'#FF3300\'>" + param1 + "</font>";
      }
      
      public static function white(param1:String) : String
      {
         return "<font color=\'#ffffff\'>" + param1 + "</font>";
      }
      
      public static function red(param1:String) : String
      {
         return "<font color=\'#ff0000\'>" + param1 + "</font>";
      }
      
      public static function green(param1:String) : String
      {
         return "<font color=\'#00ff00\'>" + param1 + "</font>";
      }
      
      public static function bule(param1:String) : String
      {
         return "<font color=\'#000ff\'>" + param1 + "</font>";
      }
      
      public static function yellow(param1:String) : String
      {
         return "<font color=\'#ffff00\'>" + param1 + "</font>";
      }
      
      public static function line(param1:String, param2:int = 0) : String
      {
         return "<textformat leading=\'" + param2 + "\'>" + param1 + "</textformat>";
      }
      
      public static function size(param1:String, param2:int = 10) : String
      {
         return "<font size=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function setColor(param1:String, param2:String) : String
      {
         return "<font color=\'" + param2 + "\'>" + param1 + "</font>";
      }
      
      public static function createInputTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "none", param6:int = 14, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:Boolean = true) : TextField
      {
         var _loc11_:TextField = createTextField(param1,param2,param3,param4,param5,param6,param7,param8,param9,4,param10);
         _loc11_.selectable = true;
         _loc11_.mouseEnabled = true;
         _loc11_.type = "input";
         return _loc11_;
      }
      
      public static function createInputTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:int = 14, param6:uint = 6233605, param7:Boolean = false, param8:uint = 0) : TextField
      {
         var _loc9_:TextField = createInputTextField(param1,param2,param3,param4,"none",param5,param6,param7,param8);
         _loc9_.wordWrap = true;
         return _loc9_;
      }
      
      public static function setFont(param1:Class, param2:String, param3:String) : void
      {
         Font.registerFont(param1);
         fonts[param2] = param3;
      }
      
      public static function changeFont(param1:TextField, param2:String) : void
      {
         param1.defaultTextFormat.font = param2;
      }
      
      public static function getFontName(param1:String) : String
      {
         return fonts[param1];
      }
      
      public static function createTextField(param1:int, param2:int, param3:int, param4:int, param5:String = "center", param6:int = 14, param7:uint = 6233605, param8:Boolean = false, param9:uint = 0, param10:int = 4, param11:Boolean = true) : TextField
      {
         var _loc12_:GlowFilter = null;
         var _loc13_:TextField = new TextField();
         _loc13_.selectable = false;
         _loc13_.mouseEnabled = false;
         _loc13_.autoSize = param5;
         _loc13_.x = param1;
         _loc13_.y = param2;
         _loc13_.width = param3;
         _loc13_.height = param4;
         var _loc14_:TextFormat = new TextFormat();
         if(param11 && TextManager.fonts[fontName])
         {
            _loc13_.embedFonts = true;
            _loc14_.font = TextManager.fonts[fontName];
         }
         _loc14_.letterSpacing = 0.5;
         _loc14_.leading = param10;
         _loc14_.size = param6;
         _loc14_.color = param7;
         _loc13_.defaultTextFormat = _loc14_;
         if(param8)
         {
            _loc12_ = new GlowFilter(param9,1,3,3,4);
            _loc13_.filters = [_loc12_];
         }
         if(param6 > 50)
         {
            throw new Error(param6 + "号字体太大了");
         }
         return _loc13_;
      }
      
      public static function createTextMultiline(param1:int, param2:int, param3:int, param4:int, param5:int = 14, param6:uint = 6233605, param7:Boolean = false, param8:uint = 0, param9:int = 4) : TextField
      {
         var _loc10_:TextField = createTextField(param1,param2,param3,param4,"none",param5,param6,param7,param8,param9);
         _loc10_.autoSize = "none";
         _loc10_.multiline = true;
         _loc10_.wordWrap = true;
         return _loc10_;
      }
      
      public static function setFontSize(param1:TextField, param2:int, param3:int = 4) : void
      {
         var _loc4_:TextFormat = param1.defaultTextFormat;
         _loc4_.size = param2;
         _loc4_.leading = param3;
         param1.defaultTextFormat = _loc4_;
      }
   }
}

