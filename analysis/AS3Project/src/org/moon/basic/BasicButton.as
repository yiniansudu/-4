package org.moon.basic
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.filters.ColorMatrixFilter;
   import org.moon.utils.NameList;
   
   public class BasicButton extends BasicContent
   {
      
      protected var _isButtonModel:Boolean;
      
      protected var icon:DisplayObject;
      
      protected var _label:String;
      
      protected var basicLabel:BasicLabel;
      
      protected var _currentStatc:String;
      
      protected var _buttonmc:MovieClip;
      
      public function BasicButton()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         addEvent();
         isButtonModel = true;
      }
      
      override public function setSkin(param1:String, param2:Object, param3:Object = null) : void
      {
         super.setSkin(param1,param2,param3);
         if(dataSkin["button-movieclip"])
         {
            buttonmc = dataSkin["button-movieclip"] as MovieClip;
            currentStatc = "button-up";
         }
      }
      
      override protected function render() : void
      {
         if(this.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-button")
               {
                  for(var _loc2_:String in NameList.list[_loc1_])
                  {
                     setSkin(_loc2_,NameList.list[_loc1_][_loc2_]);
                  }
                  break;
               }
            }
            if(_height != -1)
            {
               setSize(-1,_height);
            }
            if(_width != -1)
            {
               setSize(_width,-1);
            }
            if(basicLabel != null)
            {
               basicLabel.x = dataSkin["button-up"].width - basicLabel.textWidth >> 1;
               basicLabel.y = dataSkin["button-up"].height - basicLabel.height >> 1;
            }
         }
      }
      
      protected function onMouseHanlder(param1:MouseEvent) : void
      {
         this.removeSkinAll();
         this.removeEventListener("mouseOver",onMouseHanlder);
         switch(param1.type)
         {
            case "mouseOver":
               currentStatc = "button-over";
               this.newDispatchEvent("event-over");
               break;
            case "mouseOut":
               currentStatc = "button-up";
               this.addEventListener("mouseOver",onMouseHanlder);
               this.newDispatchEvent("event-out");
               break;
            case "mouseDown":
               currentStatc = "button-down";
               this.newDispatchEvent("event-down");
               break;
            case "mouseUp":
               currentStatc = "button-up";
               this.addEventListener("mouseOver",onMouseHanlder);
               this.newDispatchEvent("event-up");
               break;
            case "click":
               this.newDispatchEvent("event-click");
         }
      }
      
      protected function addSkin(param1:DisplayObject) : void
      {
         if(param1)
         {
            this.addChildAt(param1,0);
         }
         else
         {
            this.addChildAt(dataSkin["button-default"],0);
         }
      }
      
      protected function removeSkinAll() : void
      {
         if(!dataSkin["button-movieclip"])
         {
            for each(var _loc1_:DisplayObject in dataSkin)
            {
               if(this.contains(_loc1_))
               {
                  this.removeChild(_loc1_);
               }
            }
         }
      }
      
      public function addEvent() : void
      {
         this.addEventListener("mouseOver",onMouseHanlder);
         this.addEventListener("mouseOut",onMouseHanlder);
         this.addEventListener("mouseDown",onMouseHanlder);
         this.addEventListener("mouseUp",onMouseHanlder);
         this.addEventListener("click",onMouseHanlder);
      }
      
      public function removeEvent() : void
      {
         this.removeEventListener("mouseOver",onMouseHanlder);
         this.removeEventListener("mouseOut",onMouseHanlder);
         this.removeEventListener("mouseDown",onMouseHanlder);
         this.removeEventListener("mouseUp",onMouseHanlder);
         this.removeEventListener("click",onMouseHanlder);
      }
      
      public function addIcon(param1:DisplayObject, param2:int = 0, param3:int = 0) : void
      {
         this.icon = param1;
         this.addChild(param1);
         param1.x = param2;
         param1.y = param3;
      }
      
      public function removeIcon() : void
      {
         if(icon && this.contains(icon))
         {
            this.removeChild(icon);
            icon = null;
         }
      }
      
      public function get isButtonModel() : Boolean
      {
         return _isButtonModel;
      }
      
      public function set isButtonModel(param1:Boolean) : void
      {
         this.useHandCursor = param1;
         this.buttonMode = param1;
         this.mouseEnabled = param1;
         this.mouseChildren = param1;
         _isButtonModel = param1;
      }
      
      public function buttonIsEnabled(param1:Boolean) : void
      {
         var _loc2_:Array = null;
         var _loc3_:ColorMatrixFilter = null;
         isButtonModel = param1;
         if(param1 == true)
         {
            this.filters.length = 0;
            this.filters = null;
         }
         else
         {
            _loc2_ = [0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0.3086,0.6094,0.082,0,0,0,0,0,1,0];
            _loc3_ = new ColorMatrixFilter(_loc2_);
            this.filters = [_loc3_];
         }
      }
      
      override public function setSize(param1:Number = -1, param2:Number = -1) : void
      {
         for each(var _loc3_:DisplayObject in dataSkin)
         {
            if(param1 != -1)
            {
               _loc3_.width = param1;
            }
            if(param2 != -1)
            {
               _loc3_.height = param2;
            }
         }
         if(basicLabel != null)
         {
            basicLabel.x = param1 - basicLabel.width >> 1;
            basicLabel.y = param2 - basicLabel.height >> 1;
         }
      }
      
      public function get label() : String
      {
         return _label;
      }
      
      public function set label(param1:String) : void
      {
         if(basicLabel == null)
         {
            basicLabel = new BasicLabel();
            this.addChild(basicLabel);
         }
         basicLabel.text = param1;
         _label = param1;
      }
      
      public function setLabelSeat(param1:Number = 0, param2:Number = 0) : void
      {
         if(param1 != 0)
         {
            basicLabel.x = param1;
         }
         if(param2 != 0)
         {
            basicLabel.y = param2;
         }
      }
      
      override public function set width(param1:Number) : void
      {
         _width = param1;
         for each(var _loc2_:DisplayObject in dataSkin)
         {
            _loc2_.width = param1;
         }
      }
      
      override public function set height(param1:Number) : void
      {
         _height = param1;
         for each(var _loc2_:DisplayObject in dataSkin)
         {
            _loc2_.height = param1;
         }
      }
      
      public function set buttonmc(param1:MovieClip) : void
      {
         _buttonmc = param1;
         name = param1.name;
         currentStatc = "button-up";
      }
      
      public function get buttonmc() : MovieClip
      {
         return _buttonmc;
      }
      
      protected function set currentFrame(param1:int) : void
      {
         if(buttonmc)
         {
            this.addChildAt(buttonmc,0);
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
      
      public function get currentStatc() : String
      {
         return _currentStatc;
      }
      
      public function set currentStatc(param1:String) : void
      {
         _currentStatc = param1;
         this.removeSkinAll();
         if(param1 == "button-up")
         {
            if(buttonmc)
            {
               currentFrame = 1;
            }
            else
            {
               this.addSkin(dataSkin["button-up"]);
            }
         }
         else if(param1 == "button-over")
         {
            if(buttonmc)
            {
               currentFrame = 2;
            }
            else
            {
               this.addSkin(dataSkin["button-over"]);
            }
         }
         else if(param1 == "button-down")
         {
            if(buttonmc)
            {
               currentFrame = 3;
            }
            else
            {
               this.addSkin(dataSkin["button-down"]);
            }
         }
      }
      
      override public function dispose() : void
      {
         removeEvent();
         this.removeChildren();
         dataSkin = null;
         if(_buttonmc && _buttonmc.parent)
         {
            _buttonmc.parent.removeChild(_buttonmc);
         }
         _buttonmc = null;
         super.dispose();
      }
   }
}

