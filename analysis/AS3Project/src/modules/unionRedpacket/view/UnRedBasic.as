package modules.unionRedpacket.view
{
   import com.game.net.AssetManager;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.text.TextField;
   import modules.basic.BasicView;
   import org.moon.sun.McScrollTextBar;
   import org.moon.utils.Scale9Image;
   
   public class UnRedBasic extends BasicView
   {
      
      public var text:TextField;
      
      protected var scrollBar:McScrollTextBar;
      
      public function UnRedBasic()
      {
         super();
      }
      
      protected function createScroll(param1:int = 525, param2:int = 320) : void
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
         scrollBar.setSize(param1,param2);
         scrollBar.scrollTextTarget = text;
         scrollBar.x = text.x + text.width;
         scrollBar.y = text.y;
         this.addChild(scrollBar);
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
      
      override public function dispose() : void
      {
         if(scrollBar)
         {
            scrollBar.removeFromParent(true);
            scrollBar = null;
            text = null;
         }
      }
   }
}

