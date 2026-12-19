package modules.chat.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.filters.GlowFilter;
   import flash.text.TextFormat;
   import modules.basic.BasicView;
   import modules.chat.utils.RTF.RichTextField;
   
   public class InputView extends BasicView
   {
      
      protected var background:Sprite;
      
      protected var _text:RichTextField;
      
      private var emotionView:EmotionView;
      
      public function InputView()
      {
         super();
         setTextFormat();
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.moduleName = "chat";
         mainPanel = getMovieClip("input_panel");
         this.addChild(mainPanel);
         mainPanel.y = 264;
         mainPanel.btn_bq.addEventListener("click",onClick);
         emotionView = new EmotionView();
         _loc1_ = 0;
         while(_loc1_ < emotionView.emotions.length)
         {
            emotionView.emotions[_loc1_].addEventListener("click",onClickEmotion);
            _loc1_++;
         }
         _text = new RichTextField();
         _text.setSize(197,35);
         mainPanel.addChild(_text);
         _text.x = 48;
         _text.y = 7;
         _text.type = "input";
         _text.textfield.maxChars = 300;
         _text.textfield.multiline = false;
         _text.textfield.restrict = "^<>&";
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         this.addChild(emotionView);
         emotionView.y = mainPanel.y - emotionView.height;
         emotionView.x = emotionView.width;
         emotionView.addEventListener("mouseOver",onMouseOver);
      }
      
      protected function onMouseOver(param1:MouseEvent) : void
      {
         emotionView.stage.addEventListener("mouseMove",onFollowMouse);
      }
      
      protected function onFollowMouse(param1:MouseEvent) : void
      {
         if(checkIsOutSide(emotionView) == false)
         {
            removeEmotionView();
         }
      }
      
      private function checkIsOutSide(param1:DisplayObject) : Boolean
      {
         if(param1.mouseX > -2 && param1.mouseX < param1.width + 2)
         {
            if(param1.mouseY > -2 && param1.mouseY < param1.height + 2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function removeEmotionView() : void
      {
         emotionView.stage.removeEventListener("mouseMove",onFollowMouse);
         if(this.contains(emotionView))
         {
            this.removeChild(emotionView);
         }
      }
      
      protected function onClickEmotion(param1:MouseEvent) : void
      {
         removeEmotionView();
         var _loc2_:MovieClip = param1.currentTarget as MovieClip;
         _text.append("",[{"src":_loc2_.data}]);
      }
      
      protected function setTextFormat() : void
      {
         _text.defaultTextFormat = new TextFormat("Arial",14,16777215);
         _text.textfield.filters = [new GlowFilter(0,1,3,3,4)];
      }
      
      public function get text() : RichTextField
      {
         return _text;
      }
      
      public function get sendBtn() : DisplayObject
      {
         return mainPanel.btn_fs;
      }
   }
}

