package org.moon
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import org.moon.basic.BasicBar;
   import org.moon.basic.BasicButton;
   import org.moon.basic.BasicLabel;
   import org.moon.event.MoonEvent;
   import org.moon.utils.NameList;
   import org.moon.utils.Scale9Image;
   
   public class ListBar extends BasicBar
   {
      
      private var _index:int = 0;
      
      private var openButton:BasicButton;
      
      private var openBackground:Scale9Image;
      
      private var listBackground:Scale9Image;
      
      private var _openText:BasicLabel;
      
      private var scrollBar:ScrollBar;
      
      private var scrollContainer:Sprite;
      
      private var btnClass:Class;
      
      public var scrollHeight:int = 200;
      
      public function ListBar()
      {
         super();
         modelType = "list";
         initSkin();
      }
      
      private function initSkin() : void
      {
         _openText = new BasicLabel(17);
         openButton = new BasicButton();
         buttonDic["open"] = openButton;
      }
      
      override protected function render() : void
      {
         var _loc2_:BitmapData = null;
         if(openButton.hasSkinData == false)
         {
            for(var _loc1_:String in NameList.list)
            {
               if(_loc1_ == "model-list")
               {
                  for(var _loc3_:String in NameList.list[_loc1_])
                  {
                     if(_loc3_.split("-")[1] == "background")
                     {
                        _loc2_ = NameList.list[_loc1_][_loc3_];
                        listBackground = new Scale9Image(_loc2_.clone());
                        openBackground = new Scale9Image(_loc2_.clone());
                     }
                     else
                     {
                        setSkin(_loc3_,NameList.list[_loc1_][_loc3_],NameList.param[_loc1_][_loc3_]);
                     }
                  }
                  break;
               }
            }
         }
         btnClass = NameList.list["model-list"]["list-select-movieclip"];
         if(openBackground)
         {
            this.addChild(openBackground);
            openButton.x = openBackground.width;
         }
         else
         {
            openButton.x = _width;
         }
         this.addChild(openButton);
         this.addChild(_openText);
         _openText.text = data[index];
         openButton.newAddEventListener("event-up",onMouseHandler);
      }
      
      private function removeButtons() : void
      {
         var _loc1_:BasicButton = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < buttons.length)
         {
            _loc1_ = buttons[_loc2_];
            _loc1_.newRemoveEventListener("event-up",onSelectIndex);
            _loc1_.removeFromParent(true);
            _loc1_ = null;
            _loc2_++;
         }
         buttons.length = 0;
         this.stage.removeEventListener("mouseMove",onFollowMouse);
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
         }
      }
      
      private function onMouseHandler(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = null;
         var _loc4_:MovieClip = null;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         removeButtons();
         scrollContainer = new Sprite();
         scrollContainer.y = openHeight;
         this.addChild(scrollContainer);
         _loc5_ = 0;
         while(_loc5_ < data.length)
         {
            if(_loc5_ != index)
            {
               _loc2_ = new BasicButton();
               _loc4_ = new btnClass();
               _loc2_.setSkin("button-movieclip",_loc4_,null);
               _loc2_.label = data[_loc5_];
               _loc2_.name = String(_loc5_);
               scrollContainer.addChild(_loc2_);
               _loc2_.width = openButton.x;
               _loc2_.y = (_loc2_.height + 0) * _loc3_++;
               _loc2_.newAddEventListener("event-up",onSelectIndex);
               buttons.push(_loc2_);
               _loc2_.setLabelSeat(4,3);
            }
            _loc5_++;
         }
         if(this.height > scrollHeight)
         {
            scrollContainer.y = 0;
            scrollBar = new ScrollBar();
            scrollBar.isUpdateBarHeight = false;
            scrollBar.move(_loc2_.width,openHeight);
            scrollBar.setSize(_loc2_.width,scrollHeight);
            scrollBar.scrollTarget = scrollContainer;
            this.addChild(scrollBar);
         }
         this.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      private function get openHeight() : Number
      {
         if(openBackground)
         {
            return openBackground.height;
         }
         return _height;
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(!checkIsOutSide(this))
         {
            removeButtons();
         }
      }
      
      protected function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         if(param1.mouseX > 0 && param1.mouseX < param1.width)
         {
            if(param1.mouseY > 0 && param1.mouseY < param1.height)
            {
               return true;
            }
         }
         return false;
      }
      
      protected function onSelectIndex(param1:MoonEvent) : void
      {
         var _loc2_:BasicButton = param1.currentTarget as BasicButton;
         index = int(_loc2_.name);
         _openText.text = data[index];
         removeButtons();
         this.newDispatchEvent("change",index);
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function set index(param1:int) : void
      {
         _index = param1;
      }
      
      public function get openText() : BasicLabel
      {
         return _openText;
      }
      
      public function set openText(param1:BasicLabel) : void
      {
         _openText = param1;
      }
      
      public function updateOpenText() : void
      {
         _openText.text = data[index];
      }
      
      override public function dispose() : void
      {
         if(buttons)
         {
            removeButtons();
            buttons = null;
         }
         openButton.newRemoveEventListener("event-up",onMouseHandler);
         super.dispose();
         _data = null;
         openButton = null;
         openBackground = null;
         listBackground = null;
         _openText = null;
      }
   }
}

