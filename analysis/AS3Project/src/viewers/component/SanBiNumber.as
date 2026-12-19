package viewers.component
{
   import com.game.net.AssetManager;
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   import flash.display.MovieClip;
   
   public class SanBiNumber extends NumberComponent
   {
      
      private var _tween:TweenMax;
      
      public function SanBiNumber()
      {
         super();
         this.cacheAsBitmap = true;
         this.mouseChildren = this.mouseEnabled = false;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","sb");
         var _loc2_:MovieClip = new _loc1_();
         addChild(_loc2_);
      }
      
      override public function fly() : void
      {
         var _loc1_:TweenMax = TweenMax.to(this,1.4,{
            "y":this.y - 100,
            "alpha":0,
            "delay":1,
            "onComplete":destroy,
            "ease":Quad.easeOut
         });
         this.scaleX = this.scaleY = 4;
         _tween = TweenMax.to(this,0.2,{
            "scaleX":1,
            "scaleY":1,
            "ease":Quad.easeOut
         });
      }
      
      override public function destroy() : void
      {
         if(_tween)
         {
            _tween.kill();
         }
         _tween = null;
         super.destroy();
      }
   }
}

