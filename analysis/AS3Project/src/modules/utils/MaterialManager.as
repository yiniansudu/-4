package modules.utils
{
   import com.game.net.AssetManager;
   import com.game.utils.Singleton;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import org.moon.utils.Scale9Image;
   
   public class MaterialManager extends Singleton
   {
      
      public static const MENU_BG:String = "menu_background";
      
      public static const MENU_BTN_BG:String = "menu_button_background";
      
      public static const MENU_BTN_TXT:String = "menu_button_text";
      
      public static const MENU_ZHUANGBEI:int = 1;
      
      public static const MENU_CHUSHOU:int = 2;
      
      public static const MENU_SHIYONG:int = 3;
      
      public static const MENU_WEIYANG:int = 4;
      
      public static const MENU_RENEW:int = 5;
      
      public static const MENU_FENJIE:int = 6;
      
      public static const MENU_ZHUANGBAN:int = 7;
      
      public static const MENU_SHOUQI:int = 8;
      
      public static const MENU_QIECUO:int = 9;
      
      public static const MENU_CHAT_PRIVATE:int = 10;
      
      public static const MENU_CHECK_PERSON:int = 11;
      
      public static const MENU_BATCH_MAKE:int = 12;
      
      public static const MENU_BATCH_USE:int = 13;
      
      public static const PAGE_BTN_UP:String = "page_button_up";
      
      public static const PAGE_BTN_NUM:String = "page_button_num";
      
      public static const PAGE_BTN_DOWN:String = "page_button_down";
      
      public static const WARN_BG:String = "warn_background";
      
      public static const WARN_BTN_CANCEL:String = "warn_button_cancel";
      
      public static const WARN_BTN_SURE:String = "warn_button_sure";
      
      public static const CHECKBOX:String = "checkbox";
      
      public static const COMBOBOX:String = "combobox";
      
      public static const TIPS_BG:String = "tips_background";
      
      public static const ROLE_CIRCLE_HEAD:String = "role_circle_head";
      
      public static const ROLE_HEAD_PANEL:String = "role_head_panel";
      
      public static const MIN_BODY:String = "min_body";
      
      public static const MIN_BODY_BLACK:String = "min_body_black";
      
      public static const MAX_BODY:String = "max_body";
      
      public static const MIN_LOCK:String = "min_lock";
      
      public static const LOAD_PROP_ICON:String = "load_prop_icon";
      
      public static const LOAD_SKILL_ICON:String = "load_skill_icon";
      
      public static const RENEW_ICON:String = "renew_icon";
      
      public static const NEW_ICON:String = "new_icon";
      
      protected var _ass:AssetManager = AssetManager.getIns();
      
      public function MaterialManager()
      {
         super();
      }
      
      public static function getIns() : MaterialManager
      {
         return Singleton.getIns(MaterialManager);
      }
      
      public function getClass(param1:String) : Class
      {
         return _ass.getClass("material",param1);
      }
      
      public function getMovieClip(param1:String) : MovieClip
      {
         var _loc2_:Class = getClass(param1);
         return new _loc2_();
      }
      
      public function getBitmap(param1:String) : Bitmap
      {
         var _loc4_:Class = getClass(param1);
         var _loc2_:* = new _loc4_();
         return new Bitmap(_loc2_);
      }
      
      public function getScale9Image(param1:String) : Scale9Image
      {
         var _loc3_:MovieClip = getMovieClip(param1);
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,true,0);
         _loc2_.draw(_loc3_);
         return new Scale9Image(_loc2_.clone());
      }
   }
}

