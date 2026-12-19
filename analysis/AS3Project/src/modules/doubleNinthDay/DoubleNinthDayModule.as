package modules.doubleNinthDay
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   import modules.BasicModule;
   import org.moon.event.MoonEvent;
   import org.moon.sun.McTabBar;
   
   public class DoubleNinthDayModule extends BasicModule
   {
      
      private var tabbar:McTabBar;
      
      public function DoubleNinthDayModule()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc6_:int = 0;
         var _loc4_:String = null;
         var _loc1_:MovieClip = null;
         var _loc5_:TextField = null;
         mainPanel = addMovieClip("main_panel");
         super.render();
         var _loc2_:Array = ["重阳签到","祭祀先祖","佩戴茱萸"];
         var _loc3_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc4_ = "btn" + _loc6_;
            _loc3_.push(_loc4_);
            _loc1_ = this.getMc(_loc4_);
            _loc5_ = this.createTextField(12,17,88,27,"center",20,16765571,true,6960414);
            _loc5_.text = _loc2_[_loc6_];
            _loc1_.addChild(_loc5_);
            _loc6_++;
         }
         tabbar = this.getMcTabBar(_loc3_,mainPanel);
         tabbar.tabbarIndex = 0;
         this.createTitleText(387,501,204,"",281,"center",15,16765571);
      }
      
      override protected function onTabbarChange(param1:MoonEvent) : void
      {
         this.newDispatchEvent("change",tabbar ? tabbar.tabbarIndex : 0);
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

