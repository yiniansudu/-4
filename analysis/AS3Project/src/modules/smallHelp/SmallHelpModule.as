package modules.smallHelp
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   import models.vo.module.ItemVoManager;
   import models.vo.module.SmallHelpVo;
   import modules.ModuleBasic;
   import modules.union.model.UnionModelManager;
   import modules.utils.CreateComponent;
   import org.moon.sun.McScrollTextBar;
   import org.moon.utils.Scale9Image;
   
   public class SmallHelpModule extends ModuleBasic
   {
      
      private var text:TextField;
      
      private var title:TextField;
      
      private var scrollBar:McScrollTextBar;
      
      public function SmallHelpModule()
      {
         super();
      }
      
      override protected function init() : void
      {
         super.init();
      }
      
      override public function initialization() : void
      {
         this.moduleName = "smallHelp";
         mainContent = getMovieClip("min_help");
         this.addChild(mainContent);
         title = CreateComponent.createTextField(377,104,202,50,"center",38,16763904);
         mainContent.addChild(title);
         text = CreateComponent.createTextMultiline(200,155,525,330,"none",18);
         text.mouseEnabled = true;
         mainContent.addChild(text);
      }
      
      public function setData(param1:String) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:SmallHelpVo = ItemVoManager.getIns().getSmallHelpVoByName(param1);
         if(_loc4_)
         {
            _loc2_ = _loc4_.content;
            if(param1 == "union_yaoyuan")
            {
               _loc2_ = _loc2_.replace("num",UnionModelManager.getIns().unionConfigVo.kickPlantWeekNum);
               _loc2_ = _loc2_.replace("num",UnionModelManager.getIns().unionConfigVo.lockGroundNum);
            }
            title.text = _loc4_.title;
            _loc3_ = "<font color=\'#FFFFFF\'>" + _loc2_ + "</font><br>";
            text.htmlText = _loc3_;
            createScroll();
         }
      }
      
      public function getBtn(param1:String) : SimpleButton
      {
         return mainContent[param1];
      }
      
      private function createScroll() : void
      {
         scrollBar = new McScrollTextBar();
         scrollBar.setSkin("scroll-up-over",getBitmap("scroll-up-over"));
         scrollBar.setSkin("scroll-up-down",getBitmap("scroll-up-down"));
         scrollBar.setSkin("scroll-up-up",getBitmap("scroll-up-up"));
         scrollBar.setSkin("scroll-body-over",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-down",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-body-up",getScale9Image("scroll-body-up"));
         scrollBar.setSkin("scroll-bar-over",getScale9Image("scroll-bar-over"));
         scrollBar.setSkin("scroll-bar-down",getScale9Image("scroll-bar-down"));
         scrollBar.setSkin("scroll-bar-up",getScale9Image("scroll-bar-up"));
         scrollBar.setSkin("scroll-down-over",getBitmap("scroll-down-over"));
         scrollBar.setSkin("scroll-down-down",getBitmap("scroll-down-down"));
         scrollBar.setSkin("scroll-down-up",getBitmap("scroll-down-up"));
         scrollBar.setSize(525,320);
         scrollBar.scrollTextTarget = text;
         scrollBar.x = text.x + text.width;
         scrollBar.y = text.y;
         mainContent.addChild(scrollBar);
      }
      
      override public function getBitmap(param1:String) : Bitmap
      {
         var _loc3_:Class = AssetManager.getIns().getClass("material",param1);
         var _loc2_:BitmapData = new _loc3_();
         return new Bitmap(_loc2_);
      }
      
      private function getScale9Image(param1:String) : Scale9Image
      {
         return new Scale9Image(getBitmap(param1));
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

