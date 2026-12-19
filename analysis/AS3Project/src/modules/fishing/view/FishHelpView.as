package modules.fishing.view
{
   import flash.events.MouseEvent;
   import modules.basic.BasicView;
   import modules.fishing.model.FishingProxy;
   import modules.utils.TipEvent;
   
   public class FishHelpView extends BasicView
   {
      
      protected var tip:TipEvent;
      
      public function FishHelpView()
      {
         super();
      }
      
      override protected function render() : void
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc1_:Object = null;
         mainPanel = addMovieClip("help_panel");
         super.render();
         this.addBtnEventByName("btn_close");
         tip = new TipEvent(mainPanel);
         var _loc4_:Array = [302,303,304,305,306,307];
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            tip.addDisplayEvent("tip" + (int(_loc5_ + 1)),_loc4_[_loc5_]);
            _loc2_ = _loc5_ + 1;
            _loc3_ = FishingProxy.config["fish" + _loc2_];
            _loc1_ = JSON.parse(_loc3_);
            mainPanel["txt_" + _loc2_].text = _loc1_.changeNum;
            _loc5_++;
         }
      }
      
      override protected function onBtnClick(param1:MouseEvent) : void
      {
         this.removeFromParent();
      }
   }
}

