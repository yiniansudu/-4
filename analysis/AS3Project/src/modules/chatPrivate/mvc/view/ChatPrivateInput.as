package modules.chatPrivate.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import models.GameData;
   import modules.chat.mvc.view.EmotionView;
   import modules.chat.utils.RTF.RichTextField;
   
   public class ChatPrivateInput extends ChatPrivateBasic
   {
      
      protected var background:Sprite;
      
      protected var _text:RichTextField;
      
      private var emotionView:EmotionView;
      
      public function ChatPrivateInput()
      {
         super();
         setTextFormat(_text);
      }
      
      override protected function initialization() : void
      {
         var _loc1_:int = 0;
         this.moduleName = "chatPrivate";
         mainPanel = getMovieClip("input_panel");
         this.addChild(mainPanel);
         mainPanel.btn_bq.addEventListener("click",onClick);
         emotionView = new EmotionView();
         _loc1_ = 0;
         while(_loc1_ < emotionView.emotions.length)
         {
            emotionView.emotions[_loc1_].addEventListener("click",onClickEmotion);
            _loc1_++;
         }
         _text = new RichTextField();
         _text.setSize(324,35);
         mainPanel.addChild(_text);
         _text.x = 10;
         _text.y = 7;
         _text.type = "input";
         _text.textfield.maxChars = 100;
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
      
      protected function setTextFormat(param1:RichTextField) : void
      {
         var _loc2_:TextFormat = null;
         if(param1)
         {
            _loc2_ = new TextFormat("FZCuYuan-M03S",16,0);
            _loc2_.letterSpacing = 1;
            param1.defaultTextFormat = _loc2_;
            param1.textfield.embedFonts = true;
         }
      }
      
      public function get text() : RichTextField
      {
         return _text;
      }
      
      public function get inputData() : Object
      {
         var _loc3_:XML = text.exportXML();
         var _loc2_:String = _loc3_.toString();
         var _loc1_:Number = product.friendVo.uid;
         return {
            "targetId":_loc1_,
            "content":_loc2_,
            "uid":GameData.uid,
            "name":GameData.playName,
            "contentLength":text.contentLength
         };
      }
      
      public function clear() : void
      {
         text.clear();
      }
   }
}

