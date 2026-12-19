package modules.chat.mvc.view
{
   import flash.display.MovieClip;
   import flash.utils.getDefinitionByName;
   import modules.basic.BasicView;
   import org.moon.utils.Scale9Image;
   
   public class EmotionView extends BasicView
   {
      
      private var classs:Array = [];
      
      private var _emotions:Vector.<MovieClip> = new Vector.<MovieClip>();
      
      private var background:Scale9Image;
      
      public function EmotionView()
      {
         super();
      }
      
      override protected function initialization() : void
      {
         var _loc2_:int = 0;
         var _loc1_:MovieClip = null;
         this.moduleName = "material";
         background = new Scale9Image(getMovieClip("emotionBg"));
         background.width = 180;
         background.height = 125;
         this.addChild(background);
         classs.push(emotion001,emotion002,emotion003,emotion004,emotion005,emotion006,emotion007,emotion008,emotion009,emotion010,emotion011,emotion012,emotion013,emotion014,emotion015,emotion016,emotion017,emotion018,emotion019,emotion020,emotion021,emotion022);
         _loc2_ = 0;
         while(_loc2_ < classs.length)
         {
            _loc1_ = new classs[_loc2_]();
            this.addChild(_loc1_);
            _loc1_.x = 10 + int(_loc2_ % 6) * 28;
            _loc1_.y = 10 + int(_loc2_ / 6) * 28;
            _loc1_.data = classs[_loc2_];
            _emotions.push(_loc1_);
            _loc2_++;
         }
      }
      
      public function get emotions() : Vector.<MovieClip>
      {
         return _emotions;
      }
   }
}

