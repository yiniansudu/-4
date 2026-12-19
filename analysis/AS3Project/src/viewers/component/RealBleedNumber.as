package viewers.component
{
   import com.game.net.AssetManager;
   import com.greensock.TweenMax;
   import com.greensock.easing.Quad;
   
   public class RealBleedNumber extends NumberComponent
   {
      
      private var _tween:TweenMax;
      
      private var isAdd:Boolean;
      
      private var isRole:Boolean;
      
      public function RealBleedNumber(param1:Number, param2:Boolean, param3:Boolean)
      {
         this.isRole = param3;
         this.isAdd = param2;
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
         var _loc2_:String = "realDamageNumber";
         if(isAdd)
         {
            _loc2_ = "realDamageNumber";
         }
         else if(isRole)
         {
            _loc2_ = "realDamageNumber";
         }
         else
         {
            _loc2_ = "realDamageNumber";
         }
         var _loc1_:Class = AssetManager.getIns().getClass("mission",_loc2_);
         setTextures(_loc1_);
      }
      
      override public function fly() : void
      {
         var _loc2_:TweenMax = TweenMax.to(this,1,{
            "y":this.y - 100,
            "alpha":0,
            "delay":0.25,
            "onComplete":destroy,
            "ease":Quad.easeOut
         });
         this.scaleX = this.scaleY = 4;
         var _loc1_:Number = 1;
         _tween = TweenMax.to(this,0.2,{
            "scaleX":_loc1_,
            "scaleY":_loc1_,
            "ease":Quad.easeOut
         });
      }
      
      override public function set number(param1:int) : void
      {
         super.number = param1;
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

