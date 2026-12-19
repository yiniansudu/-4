package viewers.component
{
   import com.game.view.component.Component;
   import flash.display.MovieClip;
   import flash.events.Event;
   
   public class AnimationMovieclip extends Component
   {
      
      private var _mc:MovieClip;
      
      private var _loop:Boolean;
      
      private var speed:int;
      
      public function AnimationMovieclip(param1:Class, param2:Boolean, param3:int = 0)
      {
         super();
         this.speed = param3;
         _loop = param2;
         _mc = new param1() as MovieClip;
         _mc.cacheAsBitmap = true;
         this.mouseChildren = this.mouseEnabled = false;
         this.addChild(_mc);
         if(!_loop)
         {
            _mc.addEventListener("enterFrame",one);
         }
      }
      
      public function get mc() : MovieClip
      {
         return _mc;
      }
      
      public function clear() : void
      {
         if(_mc)
         {
            _mc.removeEventListener("enterFrame",one);
            _mc.stop();
         }
         super.destroy();
      }
      
      private function one(param1:Event) : void
      {
         if(this.speed > 0)
         {
            _mc.gotoAndStop(_mc.currentFrame + this.speed);
         }
         if(_mc.currentFrame >= _mc.totalFrames)
         {
            _mc.stop();
            destroy();
         }
      }
      
      override public function destroy() : void
      {
         if(_mc)
         {
            _mc.removeEventListener("enterFrame",one);
            _mc.stop();
         }
         super.destroy();
         dispatchEvent(new Event("complete"));
      }
      
      public function advanceTime(param1:Number) : void
      {
         var _loc2_:int = 0;
         if(_mc)
         {
            _loc2_ = _mc.currentFrame + 1;
            if(_loc2_ > _mc.totalFrames)
            {
               _loc2_ = 1;
            }
            _mc.gotoAndStop(_loc2_);
         }
      }
   }
}

