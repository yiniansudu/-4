package org.moon.sun
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   import org.moon.SliderBar;
   
   public class McSliderBar extends SliderBar
   {
      
      private var _progressmc:MovieClip;
      
      private var _barmc:MovieClip;
      
      public function McSliderBar()
      {
         super();
      }
      
      override protected function render() : void
      {
      }
      
      public function get progressmc() : MovieClip
      {
         return _progressmc;
      }
      
      public function set progressmc(param1:MovieClip) : void
      {
         _progressmc = param1;
         totalLength = param1.width;
         setSize(param1.width,param1.height);
         maskQuad.x = param1.x;
         maskQuad.y = param1.y;
         param1.parent.addChild(maskQuad);
         param1.mask = maskQuad;
      }
      
      public function get barmc() : MovieClip
      {
         return _barmc;
      }
      
      public function set barmc(param1:MovieClip) : void
      {
         _barmc = param1;
         _barmc.buttonMode = true;
         _barmc.addEventListener("mouseDown",start);
      }
      
      protected function start(param1:MouseEvent) : void
      {
         _barmc.startDrag(false,new Rectangle(0,bar.y,totalLength,0));
         _barmc.stage.addEventListener("mouseMove",onMove);
         _barmc.stage.addEventListener("mouseUp",onStop);
      }
      
      override protected function onMove(param1:MouseEvent) : void
      {
         value = _barmc.x / totalLength;
      }
      
      override protected function onStop(param1:MouseEvent) : void
      {
         _barmc.stopDrag();
         _barmc.stage.removeEventListener("mouseMove",onMove);
         _barmc.stage.removeEventListener("mouseUp",onStop);
         this.newDispatchEvent("event-up",_value);
      }
      
      override public function resetBar() : void
      {
         _barmc.x = value * totalLength;
      }
      
      override public function dispose() : void
      {
         onStop(null);
         _barmc.removeEventListener("mouseDown",start);
      }
   }
}

