package modules.antiAddiction.view
{
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.TextManager;
   import org.moon.TipsManager;
   
   public class WarnPanel extends AABasic
   {
      
      public function WarnPanel()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.createTip();
      }
      
      protected function createTip() : void
      {
         var _loc2_:TextField = TextManager.createTextMultiline(297,270,370,65,18,15553536);
         var _loc1_:String = Unify.tip(515);
         this.addChild(_loc2_);
         _loc2_.htmlText = TipsManager.align(_loc1_);
      }
   }
}

