package org.moon.sun
{
   import flash.display.DisplayObject;
   import flash.filters.ColorMatrixFilter;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicLabel;
   
   public class McButton extends BasicButton
   {
      
      private var _hasIcon:Boolean;
      
      private var _isGray:Boolean;
      
      public var data:Object = {};
      
      public function McButton()
      {
         super();
      }
      
      override protected function initialization() : void
      {
      }
      
      override protected function render() : void
      {
      }
      
      override protected function set currentFrame(param1:int) : void
      {
         if(buttonmc)
         {
            if(param1 <= 3)
            {
               if(buttonmc.totalFrames == 2)
               {
                  if(param1 == 3)
                  {
                     param1 = 2;
                  }
               }
               if(buttonmc.totalFrames == 1)
               {
                  if(param1 >= 2)
                  {
                     param1 = 1;
                  }
               }
               buttonmc.gotoAndStop(param1);
            }
         }
      }
      
      override public function addEvent() : void
      {
         this.removeEvent();
         buttonmc.addEventListener("mouseOver",onMouseHanlder);
         buttonmc.addEventListener("mouseOut",onMouseHanlder);
         buttonmc.addEventListener("mouseDown",onMouseHanlder);
         buttonmc.addEventListener("mouseUp",onMouseHanlder);
      }
      
      override public function removeEvent() : void
      {
         if(buttonmc)
         {
            buttonmc.removeEventListener("mouseOver",onMouseHanlder);
            buttonmc.removeEventListener("mouseOut",onMouseHanlder);
            buttonmc.removeEventListener("mouseDown",onMouseHanlder);
            buttonmc.removeEventListener("mouseUp",onMouseHanlder);
         }
      }
      
      override public function addIcon(param1:DisplayObject, param2:int = 0, param3:int = 0) : void
      {
         this.icon = param1;
         buttonmc.addChild(param1);
         param1.x = param2;
         param1.y = param3;
         _hasIcon = true;
      }
      
      override public function removeIcon() : void
      {
         if(icon && buttonmc.contains(icon))
         {
            buttonmc.removeChild(icon);
            icon = null;
            _hasIcon = false;
         }
      }
      
      override public function get isButtonModel() : Boolean
      {
         return _isButtonModel;
      }
      
      override public function set isButtonModel(param1:Boolean) : void
      {
         buttonmc.useHandCursor = param1;
         buttonmc.buttonMode = param1;
         buttonmc.mouseEnabled = param1;
         buttonmc.mouseChildren = param1;
         _isButtonModel = param1;
      }
      
      override public function buttonIsEnabled(param1:Boolean) : void
      {
         var _loc2_:Array = null;
         var _loc3_:ColorMatrixFilter = null;
         isButtonModel = param1;
         if(param1 == true)
         {
            buttonmc.filters.length = 0;
            buttonmc.filters = null;
            _isGray = false;
         }
         else
         {
            _loc2_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc3_ = new ColorMatrixFilter(_loc2_);
            buttonmc.filters = [_loc3_];
            _isGray = true;
         }
      }
      
      override public function set currentStatc(param1:String) : void
      {
         _currentStatc = param1;
         if(param1 == "button-up")
         {
            currentFrame = 1;
         }
         else if(param1 == "button-over")
         {
            if(isGray == false)
            {
               currentFrame = 2;
            }
         }
         else if(param1 == "button-down")
         {
            if(isGray == false)
            {
               currentFrame = 3;
            }
         }
      }
      
      public function get isGray() : Boolean
      {
         return _isGray;
      }
      
      public function get hasIcon() : Boolean
      {
         return _hasIcon;
      }
      
      override public function set visible(param1:Boolean) : void
      {
         buttonmc.visible = param1;
      }
      
      public function getIcon() : DisplayObject
      {
         return icon;
      }
      
      public function setLabel(param1:BasicLabel) : void
      {
         basicLabel = param1;
      }
      
      public function getLabel() : BasicLabel
      {
         return basicLabel;
      }
      
      public function setPosition(param1:Number, param2:Number) : void
      {
         buttonmc.x = param1;
         buttonmc.y = param2;
      }
      
      public function gotoStop(param1:int, param2:Boolean = false) : void
      {
         if(buttonmc)
         {
            buttonmc.gotoAndStop(param1);
            if(param2)
            {
               this.isButtonModel = false;
               this.removeEvent();
            }
         }
      }
   }
}

