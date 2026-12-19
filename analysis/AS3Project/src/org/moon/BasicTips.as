package org.moon
{
   import flash.filters.DropShadowFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.Font;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import modules.utils.MaterialManager;
   import org.moon.basic.BasicContent;
   import org.moon.utils.Scale9Image;
   
   public class BasicTips extends BasicContent
   {
      
      protected var background:Scale9Image;
      
      public function BasicTips()
      {
         super();
         background = MaterialManager.getIns().getScale9Image("tips_background");
         background.scale9Grid = new Rectangle(45,30,1,1);
         var _loc1_:Class = MaterialManager.getIns().getClass("Font1");
         Font.registerFont(_loc1_);
      }
      
      protected function setTextField(param1:String, param2:Number = 0, param3:Number = 0, param4:uint = 16777215, param5:int = 17, param6:Boolean = true) : TextField
      {
         var _loc8_:TextField = new TextField();
         _loc8_.embedFonts = true;
         _loc8_.autoSize = "left";
         if(param1 != "")
         {
            _loc8_.width = background.width - 40;
         }
         _loc8_.multiline = true;
         _loc8_.wordWrap = param6;
         _loc8_.x = param2;
         _loc8_.y = param3;
         var _loc9_:TextFormat = new TextFormat();
         _loc9_.letterSpacing = 1;
         _loc9_.font = "FZCuYuan-M03S";
         _loc9_.size = param5;
         _loc9_.color = param4;
         _loc8_.defaultTextFormat = _loc9_;
         _loc8_.text = param1 || "";
         var _loc10_:RegExp = /\\n/g;
         _loc8_.text = _loc8_.text.replace(_loc10_,"\n");
         var _loc7_:GlowFilter = getGlowFilter();
         _loc8_.filters = [_loc7_];
         this.addChild(_loc8_);
         return _loc8_;
      }
      
      protected function getGlowFilter(param1:uint = 0) : GlowFilter
      {
         return new GlowFilter(param1,1,3,3,4);
      }
      
      protected function getGradientGlowFilter(param1:uint = 0) : DropShadowFilter
      {
         return new DropShadowFilter(0,45,param1,1,4,4,4,2);
      }
   }
}

