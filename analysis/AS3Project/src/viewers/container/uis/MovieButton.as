package viewers.container.uis
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   
   public class MovieButton
   {
      
      private var _mc:MovieClip;
      
      private var _enabled:Boolean;
      
      private var onClickFunc:Function;
      
      public var data:Object;
      
      public function MovieButton(param1:MovieClip, param2:Function)
      {
         super();
         this.onClickFunc = param2;
         this.mc = param1;
         this.mc.gotoAndStop(1);
         this.mc.addEventListener("mouseOver",onMouseOver);
         this.mc.addEventListener("mouseOut",onMouseOut);
         this.mc.addEventListener("click",onClick);
      }
      
      private function onMouseOver(param1:MouseEvent) : void
      {
         this.mc.gotoAndStop(2);
      }
      
      private function onMouseOut(param1:MouseEvent) : void
      {
         this.mc.gotoAndStop(1);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.mc.gotoAndStop(3);
         this.onClickFunc.call(null,this.data);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         _enabled = param1;
         if(enabled == false)
         {
            this.mc.mouseEnabled = this.mc.mouseChildren = false;
            this.mc.gotoAndStop("lock");
         }
         else
         {
            this.mc.mouseChildren = false;
            this.mc.mouseEnabled = true;
            this.mc.gotoAndStop(1);
         }
      }
      
      public function get enabled() : Boolean
      {
         return _enabled;
      }
      
      public function get mc() : MovieClip
      {
         return _mc;
      }
      
      public function set mc(param1:MovieClip) : void
      {
         _mc = param1;
      }
      
      public function Destroy() : void
      {
         this.enabled = false;
         this.mc.removeEventListener("click",onClick);
         this.mc.removeEventListener("mouseOver",onMouseOver);
         this.mc.removeEventListener("mouseOut",onMouseOut);
         if(this.mc.parent && this.mc.parent.contains(this.mc))
         {
            this.mc.parent.removeChild(this.mc);
         }
      }
   }
}

