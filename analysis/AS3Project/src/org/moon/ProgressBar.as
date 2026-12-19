package org.moon
{
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import org.moon.basic.BasicBar;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class ProgressBar extends BasicBar
   {
      
      protected var bar:Scale9Image;
      
      protected var _value:Number;
      
      private var maskQuad:Sprite;
      
      private var _width1:Number = 100;
      
      private var _height1:Number = 18;
      
      public function ProgressBar()
      {
         modelType = "progress";
         setSize(_width1,_height1);
         super();
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         if(param1 == "progress-background")
         {
            setBackground(param2,param3);
         }
         else if(param1 == "progress-bar")
         {
            bar = new Scale9Image(param2.clone());
         }
      }
      
      override protected function render() : void
      {
         var _loc4_:Object = null;
         var _loc2_:BitmapData = null;
         for(var _loc1_:String in NameList.list)
         {
            if(_loc1_ == "model-progress")
            {
               for(var _loc3_:String in NameList.list[_loc1_])
               {
                  if(_loc3_.split("-")[1] == "background")
                  {
                     _loc4_ = NameList.list[_loc1_][_loc3_];
                     setBackground(_loc4_,NameList.param[_loc1_][_loc3_]);
                  }
                  else
                  {
                     _loc2_ = NameList.list[_loc1_][_loc3_];
                     if(!bar)
                     {
                        bar = new Scale9Image(_loc2_.clone());
                     }
                  }
               }
               break;
            }
         }
         if(bar && background)
         {
            bar.width = background.width = _width1;
            bar.height = background.height = _height1;
            this.addChild(background);
            this.addChild(bar);
            bar.mask = maskQuad;
            this.addChild(maskQuad);
         }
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
         _width1 = param1;
         _height1 = param2;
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
         maskQuad.scaleX = value;
      }
   }
}

