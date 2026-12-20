package viewers.container
{
   import flash.display.GradientType;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Matrix;
   import flash.text.TextField;
   import flash.text.TextFormat;

   internal final class TownSaveButtonSkin
   {
      public static function applyTo(toolbar:MovieClip) : void
      {
         for(var i:int = 0;i < toolbar.numChildren;i++)
         {
            var button:Sprite = toolbar.getChildAt(i) as Sprite;
            if(!button || button.numChildren != 1)
            {
               continue;
            }
            var oldLabel:TextField = button.getChildAt(0) as TextField;
            if(!oldLabel || oldLabel.text != "保存")
            {
               continue;
            }
            // Retain the existing click handler and the game's save-button visibility setting.
            button.name = "btn_town_save";
            button.x = 513;
            button.y = 508;
            button.buttonMode = true;
            button.mouseChildren = false;
            oldLabel.visible = false;
            var label:TextField = new TextField();
            label.defaultTextFormat = new TextFormat("_sans",18,0xFFE2A0,true,null,null,null,null,"center");
            label.text = "保存";
            label.width = 66;
            label.height = 26;
            label.y = 45;
            label.selectable = false;
            label.mouseEnabled = false;
            label.filters = [new GlowFilter(0x211209,1,4,4,8)];
            button.addChild(label);
            draw(button,false);
            button.addEventListener(MouseEvent.ROLL_OVER,function(event:MouseEvent):void { draw(button,true); });
            button.addEventListener(MouseEvent.ROLL_OUT,function(event:MouseEvent):void { draw(button,false); });
            return;
         }
      }

      private static function draw(button:Sprite, hover:Boolean) : void
      {
         var matrix:Matrix = new Matrix();
         matrix.createGradientBox(55,55,Math.PI / 2,5,0);
         button.graphics.clear();
         button.graphics.beginFill(0,0);
         button.graphics.drawRect(0,0,66,68);
         button.graphics.endFill();
         button.graphics.lineStyle(3,0x21130C);
         button.graphics.beginGradientFill(GradientType.LINEAR,hover ? [0xFFE7A3,0xD59640,0x6F3B18] : [0xEFCA78,0x9B5C21,0x3B2115],[1,1,1],[0,135,255],matrix);
         button.graphics.drawCircle(33,27,26);
         button.graphics.endFill();
         button.graphics.lineStyle(2,0xDC9F49);
         button.graphics.beginFill(hover ? 0x714317 : 0x3C291D);
         button.graphics.drawCircle(33,27,21);
         button.graphics.endFill();
         // Gold down arrow and tray use the shape and contrast of neighbouring icons.
         button.graphics.lineStyle(2,0x1C100A);
         button.graphics.beginFill(0xFFDE81);
         button.graphics.moveTo(28,13);
         button.graphics.lineTo(38,13);
         button.graphics.lineTo(38,25);
         button.graphics.lineTo(44,25);
         button.graphics.lineTo(33,36);
         button.graphics.lineTo(22,25);
         button.graphics.lineTo(28,25);
         button.graphics.lineTo(28,13);
         button.graphics.endFill();
         button.graphics.lineStyle(4,0xEAB75C);
         button.graphics.moveTo(21,32);
         button.graphics.lineTo(21,41);
         button.graphics.lineTo(45,41);
         button.graphics.lineTo(45,32);
      }
   }
}
