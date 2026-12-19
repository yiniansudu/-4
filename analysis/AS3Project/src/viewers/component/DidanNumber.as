package viewers.component
{
   import com.game.net.AssetManager;
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   import flash.display.MovieClip;
   
   public class DidanNumber extends NumberComponent
   {
      
      private var _tween:TweenMax;
      
      public function DidanNumber(param1:Number)
      {
         super();
         _number = param1;
         this.intervel = -2;
         this.cacheAsBitmap = true;
         this.mouseChildren = this.mouseEnabled = false;
         number = _number;
      }
      
      override public function initialization() : void
      {
         super.initialization();
         var _loc1_:Class = AssetManager.getIns().getClass("mission","didanNumber");
         if(!_loc1_)
         {
            _loc1_ = AssetManager.getIns().getClass("mission","bleedNumber");
         }
         setTextures(_loc1_);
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
      
      override public function set number(param1:int) : void
      {
         super.number = param1;
         var _loc2_:Class = AssetManager.getIns().getClass("mission","didan");
         var _loc3_:MovieClip = new _loc2_();
         addChild(_loc3_);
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

