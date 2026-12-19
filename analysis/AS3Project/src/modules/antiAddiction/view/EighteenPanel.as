package modules.antiAddiction.view
{
   import flash.text.TextField;
   import modules.utils.Unify;
   import org.moon.TextManager;
   
   public class EighteenPanel extends AABasic
   {
      
      public function EighteenPanel()
      {
         super();
      }
      
      override protected function render() : void
      {
         this.createTip();
      }
      
      protected function createTip() : void
      {
         var _loc2_:TextField = TextManager.createTextMultiline(245,208,422,136,18,15553536);
         var _loc1_:String = Unify.tip(514);
         this.addChild(_loc2_);
         _loc2_.htmlText = _loc1_;
      }
   }
}

