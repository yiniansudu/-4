package org.moon
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class SliderBar extends BasicBar
   {
      
      protected var progress:Scale9Image;
      
      protected var bar:BasicButton;
      
      protected var _value:Number = 0;
      
      protected var maskQuad:Sprite;
      
      protected var totalLength:Number;
      
      public function SliderBar()
      {
         super();
         modelType = "slider";
         initSkin();
         _width = 100;
         _height = 8;
         setSize(_width,_height);
      }
      
      protected function initSkin() : void
      {
         bar = new BasicButton();
         buttonDic["bar"] = bar;
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(param1 == "radio-background")
         {
            if(!background)
            {
               background = new Scale9Image(param2.clone());
            }
         }
         else if(param1 == "radio-progress")
         {
            if(!progress)
            {
               progress = new Scale9Image(param2.clone());
            }
         }
      }
      
      override protected function render() : void
      {
         var _loc2_:BitmapData = null;
         for(var _loc1_:String in NameList.list)
         {
            if(_loc1_ == "model-slider")
            {
               for(var _loc3_:String in NameList.list[_loc1_])
               {
                  if(_loc3_.split("-")[1] == "background")
                  {
                     _loc2_ = NameList.list[_loc1_][_loc3_];
                     if(!background)
                     {
                        background = new Scale9Image(_loc2_.clone());
                     }
                  }
                  else if(_loc3_.split("-")[1] == "progress")
                  {
                     _loc2_ = NameList.list[_loc1_][_loc3_];
                     if(!progress)
                     {
                        progress = new Scale9Image(_loc2_.clone());
                     }
                  }
                  else
                  {
                     setSkin(_loc3_,NameList.list[_loc1_][_loc3_],NameList.param[_loc1_][_loc3_]);
                  }
               }
               break;
            }
         }
         if(progress && background)
         {
            bar.label = "";
            totalLength = background.width - bar.width;
            progress.width = background.width = _width;
            progress.height = background.height = _height;
            this.addChild(background);
            this.addChild(progress);
            this.addChild(bar);
            bar.y = background.height - bar.height >> 1;
            progress.mask = maskQuad;
            this.addChild(maskQuad);
            bar.x = value * totalLength;
            bar.label = (int(value * 100)).toString();
            bar.setLabelSeat(-4,-15);
            bar.newAddEventListener("event-down",onStart);
         }
      }
      
      protected function onStart(param1:MoonEvent) : void
      {
         bar.startDrag(false,new Rectangle(0,bar.y,totalLength,0));
         bar.stage.addEventListener("mouseMove",onMove);
         bar.stage.addEventListener("mouseUp",onStop);
      }
      
      protected function onMove(param1:MouseEvent) : void
      {
         value = bar.x / totalLength;
         bar.label = (int(value * 100)).toString();
      }
      
      protected function onStop(param1:MouseEvent) : void
      {
         bar.stopDrag();
         bar.stage.removeEventListener("mouseMove",onMove);
         bar.stage.removeEventListener("mouseUp",onStop);
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         if(maskQuad)
         {
            maskQuad = null;
         }
         maskQuad = new Sprite();
         maskQuad.graphics.beginFill(0);
         maskQuad.graphics.drawRect(0,0,param1,param2);
         maskQuad.graphics.endFill();
         _width = param1;
         _height = param2;
      }
      
      public function get value() : Number
      {
         return _value;
      }
      
      public function set value(param1:Number) : void
      {
         if(param1 > 1)
         {
            param1 = 1;
         }
         else if(param1 < 0)
         {
            param1 = 0;
         }
         _value = param1;
         maskQuad.scaleX = _value;
         this.newDispatchEvent("change",_value);
      }
      
      public function resetBar() : void
      {
         bar.x = value * totalLength;
         bar.label = (int(value * 100)).toString();
      }
   }
}

