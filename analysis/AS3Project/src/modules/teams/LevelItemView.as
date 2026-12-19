package modules.teams
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import models.configs.LevelConfigVO;
   import viewers.component.ViewerBasic;
   
   public class LevelItemView extends ViewerBasic
   {
      
      private var _mc:MovieClip;
      
      private var _lv:LevelConfigVO;
      
      public function LevelItemView(param1:Class, param2:LevelConfigVO)
      {
         super();
         this._lv = param2;
         _mc = new param1();
         addChild(_mc);
         _mc.txt_level = buildText(_mc.txt_level);
         _mc.txt_level.text = param2.name;
         _mc.mc_click.gotoAndStop(1);
         var _loc3_:String = AssetsURL.getIconUrl(param2.icon,"map");
         AssetManager.getIns().loadAsset(_loc3_,"pic",onC);
      }
      
      private function onC(... rest) : void
      {
         var _loc3_:AssetItem = rest[0];
         var _loc2_:Bitmap = new Bitmap(_loc3_.bitmap.bitmapData);
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _mc.mc_pic.addChild(_loc2_);
      }
      
      public function get levelConfig() : LevelConfigVO
      {
         return _lv;
      }
      
      public function set selected(param1:Boolean) : void
      {
         if(param1)
         {
            _mc.mc_click.gotoAndStop(2);
         }
         else
         {
            _mc.mc_click.gotoAndStop(1);
         }
      }
      
      private function buildText(param1:TextField, param2:Boolean = false) : TextField
      {
         var _loc4_:TextField = new TextField();
         _loc4_.embedFonts = true;
         var _loc3_:TextFormat = param1.defaultTextFormat;
         if(_loc4_)
         {
            _loc4_.multiline = param2;
            _loc4_.wordWrap = param2;
         }
         _loc4_.defaultTextFormat = _loc3_;
         param1.visible = false;
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.width = param1.width;
         _loc4_.height = param1.height;
         param1.parent.addChild(_loc4_);
         _loc4_.filters = param1.filters;
         _loc4_.selectable = false;
         _loc4_.mouseEnabled = false;
         return _loc4_;
      }
   }
}

