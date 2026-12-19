package modules.nextCopyNotice
{
   import com.game.net.AssetItem;
   import com.game.net.AssetManager;
   import com.game.net.AssetsURL;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import modules.ModuleBasic;
   import modules.utils.MaterialManager;
   
   public class NextCopyNoticeModule extends ModuleBasic
   {
      
      private var url:String;
      
      private var icon:Bitmap;
      
      private var container:MovieClip;
      
      public function NextCopyNoticeModule(param1:Object)
      {
         url = String(param1);
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "nextCopyNotice";
         mainContent = getMovieClip("main_panel");
         container = mainContent.container;
         this.addChild(mainContent);
         icon = MaterialManager.getIns().getBitmap("load_prop_icon");
         icon.x = 529 - icon.width >> 1;
         icon.y = 320 - icon.height >> 1;
         container.addChild(icon);
         AssetManager.getIns().loadAsset(AssetsURL.getNoticeUrl(url),"pic",onComplete);
      }
      
      private function onComplete(... rest) : void
      {
         if(icon)
         {
            container.removeChild(icon);
            icon = null;
         }
         var _loc2_:AssetItem = rest[0];
         icon = _loc2_.bitmap;
         container.addChild(icon);
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
   }
}

