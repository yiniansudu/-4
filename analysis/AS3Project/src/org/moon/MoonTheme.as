package org.moon
{
   import com.game.net.AssetManager;
   import flash.display.MovieClip;
   import org.moon.basic.BasicUI;
   import org.moon.utils.NameList;
   
   public class MoonTheme
   {
      
      public static const COLOR_BUTTON_OVER:uint = 15365376;
      
      public static const COLOR_BUTTON_DOWN:uint = 16744448;
      
      public static const COLOR_BUTTON_UP:uint = 16749092;
      
      public static const COLOR_SCROLL_UP_OVER:uint = 15365376;
      
      public static const COLOR_SCROLL_UP_DOWN:uint = 16749092;
      
      public static const COLOR_SCROLL_UP_UP:uint = 16744448;
      
      public static const COLOR_SCROLL_BODY:uint = 16772829;
      
      public static const COLOR_SCROLL_BAR_OVER:uint = 10440704;
      
      public static const COLOR_SCROLL_BAR_DOWN:uint = 8667648;
      
      public static const COLOR_SCROLL_BAR_UP:uint = 12279296;
      
      public static const COLOR_TIPS_BG:uint = 13421772;
      
      public function MoonTheme()
      {
         super();
         NameList.add("model-button","button-over",BasicUI.getBitmapData(BasicUI.getRoundRect(80,30,15365376)));
         NameList.add("model-button","button-up",BasicUI.getBitmapData(BasicUI.getRoundRect(80,30,16749092)));
         NameList.add("model-button","button-down",BasicUI.getBitmapData(BasicUI.getRoundRect(80,30,16744448)));
         NameList.add("model-scroll","scroll-up-over",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,15365376)));
         NameList.add("model-scroll","scroll-up-down",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16749092)));
         NameList.add("model-scroll","scroll-up-up",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16744448)));
         NameList.add("model-scroll","scroll-body-over",BasicUI.getBitmapData(BasicUI.getRoundRect(18,50,16772829)));
         NameList.add("model-scroll","scroll-body-down",BasicUI.getBitmapData(BasicUI.getRoundRect(18,50,16772829)));
         NameList.add("model-scroll","scroll-body-up",BasicUI.getBitmapData(BasicUI.getRoundRect(18,50,16772829)));
         NameList.add("model-scroll","scroll-bar-over",BasicUI.getBitmapData(BasicUI.getRoundRect(18,20,10440704)));
         NameList.add("model-scroll","scroll-bar-down",BasicUI.getBitmapData(BasicUI.getRoundRect(18,20,8667648)));
         NameList.add("model-scroll","scroll-bar-up",BasicUI.getBitmapData(BasicUI.getRoundRect(18,20,12279296)));
         NameList.add("model-scroll","scroll-bar-line",BasicUI.getBitmapData(BasicUI.getScrollLineBar(9,9,0)));
         NameList.add("model-scroll","scroll-down-over",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,15365376,0,180)));
         NameList.add("model-scroll","scroll-down-down",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16749092,0,180)));
         NameList.add("model-scroll","scroll-down-up",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16744448,0,180)));
         NameList.add("model-page","page-up-over",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,15365376,0,-90)));
         NameList.add("model-page","page-up-up",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16749092,0,-90)));
         NameList.add("model-page","page-up-down",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16744448,0,-90)));
         NameList.add("model-page","page-down-over",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,15365376,0,90)));
         NameList.add("model-page","page-down-up",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16749092,0,90)));
         NameList.add("model-page","page-down-down",BasicUI.getBitmapData(BasicUI.getArrowRoundRect(18,18,16744448,0,90)));
         NameList.add("model-page","page-background",BasicUI.getBitmapData(BasicUI.getRoundRect(50,18,16744448)));
         NameList.add("model-tips","tips-background",BasicUI.getBitmapData(BasicUI.getRoundRect(20,20,13421772)));
         NameList.add("model-warn","warn-sure-movieclip",getClass("warn_button_sure"));
         NameList.add("model-warn","warn-cancel-movieclip",getClass("warn_button_cancel"));
         NameList.add("model-warn","warn-background",BasicUI.getBitmapData(getMovieClip("warn_background_2")));
         NameList.add("model-autowarn","autowarn-background",BasicUI.getBitmapData(getMovieClip("warn_background")));
         NameList.add("model-list","list-select-movieclip",getClass("list_button_select"));
         NameList.add("model-list","list-background",BasicUI.getBitmapData(BasicUI.getRoundRect(120,20,13421772)));
         NameList.add("model-number","number-up-over",BasicUI.getBitmapData(BasicUI.getRemoveRoundRect(18,18,15365376)));
         NameList.add("model-number","number-up-up",BasicUI.getBitmapData(BasicUI.getRemoveRoundRect(18,18,16749092)));
         NameList.add("model-number","number-up-down",BasicUI.getBitmapData(BasicUI.getRemoveRoundRect(18,18,16744448)));
         NameList.add("model-number","number-down-over",BasicUI.getBitmapData(BasicUI.getAddRoundRect(18,18,15365376)));
         NameList.add("model-number","number-down-up",BasicUI.getBitmapData(BasicUI.getAddRoundRect(18,18,16749092)));
         NameList.add("model-number","number-down-down",BasicUI.getBitmapData(BasicUI.getAddRoundRect(18,18,16744448)));
         NameList.add("model-number","number-background",BasicUI.getBitmapData(BasicUI.getRoundRect(50,18,16744448)));
         NameList.add("model-progress","progress-bar",BasicUI.getBitmapData(BasicUI.getRoundRect(100,18,16749092)));
         NameList.add("model-progress","progress-background",BasicUI.getBitmapData(BasicUI.getRoundRect(100,18,13421772)));
         NameList.add("model-slider","slider-bar-up",BasicUI.getBitmapData(BasicUI.getRoundRect(8,14,12279296)));
         NameList.add("model-slider","slider-bar-down",BasicUI.getBitmapData(BasicUI.getRoundRect(8,14,10440704)));
         NameList.add("model-slider","slider-bar-over",BasicUI.getBitmapData(BasicUI.getRoundRect(8,14,8667648)));
         NameList.add("model-slider","radio-progress",BasicUI.getBitmapData(BasicUI.getRoundRect(100,5,16749092)));
         NameList.add("model-slider","radio-background",BasicUI.getBitmapData(BasicUI.getRoundRect(100,5,13421772)));
      }
      
      public function getClass(param1:String) : Class
      {
         var _loc3_:AssetManager = AssetManager.getIns();
         return _loc3_.getClass("material",param1);
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
   }
}

